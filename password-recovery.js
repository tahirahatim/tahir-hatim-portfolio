const SUPA=window.supabase?.createClient(window.SUPABASE_URL,window.SUPABASE_PUBLISHABLE_KEY);
const $=id=>document.getElementById(id);
let adminSessionVerified=false,verificationInProgress=false;

function setStatus(message,state=''){const status=$('resetStatus');status.textContent=message;status.dataset.state=state}

async function verifyAdminSession(session){
  if(!SUPA){setStatus('Supabase client did not load. Refresh this page and try again.','error');return}
  if(!session){setStatus('This recovery link is invalid or expired. Return to studio sign in and request a new link.','error');return}
  if(adminSessionVerified||verificationInProgress)return;
  verificationInProgress=true;
  try{
    const {data:isAdmin,error}=await SUPA.rpc('is_portfolio_admin');
    if(error||isAdmin!==true){await SUPA.auth.signOut();setStatus('This recovery link is not authorized for the portfolio administrator. Request a new link from studio sign in.','error');return}
    adminSessionVerified=true;
    $('resetForm').hidden=false;
    setStatus('Recovery link verified. Choose a new password of at least 12 characters.');
    $('newPassword').focus();
  }catch(error){setStatus('Unable to verify this recovery link. Return to studio sign in and try again.','error')}
  finally{verificationInProgress=false}
}

async function initializeRecovery(){
  if(!SUPA){setStatus('Supabase client did not load. Refresh this page and try again.','error');return}
  SUPA.auth.onAuthStateChange((event,session)=>{
    if(event==='PASSWORD_RECOVERY'&&session)setTimeout(()=>verifyAdminSession(session),0);
  });
  try{
    const {data:{session},error}=await SUPA.auth.getSession();
    if(error){setStatus('Unable to verify this recovery link. Return to studio sign in and request a new one.','error');return}
    if(session)await verifyAdminSession(session);
    else setStatus('This recovery link is invalid or expired. Return to studio sign in and request a new link.','error');
  }catch(error){setStatus('Unable to verify this recovery link. Return to studio sign in and request a new one.','error')}
}

$('resetForm').addEventListener('submit',async event=>{
  event.preventDefault();
  if(!adminSessionVerified){setStatus('Verify a valid administrator recovery link before changing the password.','error');return}
  const password=$('newPassword').value,confirmation=$('confirmPassword').value;
  if(password!==confirmation){setStatus('The passwords do not match.','error');$('confirmPassword').focus();return}
  if(password.length<12){setStatus('Choose a password with at least 12 characters.','error');$('newPassword').focus();return}
  const button=$('updatePassword');button.disabled=true;setStatus('Updating your password…');
  try{
    const {error}=await SUPA.auth.updateUser({password});
    if(error){setStatus(error.message,'error');return}
    adminSessionVerified=false;
    $('resetForm').hidden=true;
    $('resetComplete').hidden=false;
    $('resetForm').reset();
    setStatus('Password updated successfully.','success');
    try{await SUPA.auth.signOut()}catch(signOutError){}
  }catch(error){setStatus('Unable to update the password. Please retry the recovery link.','error')}
  finally{button.disabled=false}
});

initializeRecovery();
