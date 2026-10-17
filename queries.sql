create role tf_provisioner;
create role tf_object_provisioner;
create role tf_grant_provisioner;
grant role tf_object_provisioner to role tf_provisioner;
grant role tf_grant_provisioner to role tf_provisioner;

show users;

create user tf_svc_user type =service
default_role=tf_provisioner
rsa_public_key="MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAmbgdPWpyIbnPUU+WDezs
mqvE1VqJpWhVuyvQiehncZMLeQjyiUQMRM//EZHJYLH0yRPdhCvvFexETA/p2ITS
TzBdLDEh/AP9oZlOCSoG7uX3m1JYhjl1mqHQn4W3zZeGwzrUHsBusWvZwAKXgpeF
yGOLXlABbxC/KCCKY5ok/+pViNLuvp0LKOa4o4xrcGPMVUJLiS3vcs4mt5zhEI0S
0W1c51Jl0tq4opVmZ3ZteYXIgobj9PHt2WGLcpZvB1dwWhzEwwqld268PLG6ORce
3G13HlNU7VnwVqD6wYgvdRMxAXGED7Xamc0wXC3xDvxHR+ZwiexskJ4wP4Pm0YxS
rwIDAQAB";

alter user tf_svc_user set rsa_public_key="MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAikUncmb7/t650ngxKIBz
e8vU0OIir4u/KfHHO6flzWI1RYzGYsxPQ8w9+sF2gbP0fKqVMJR1a4H+3Zz2nX5Y
OI5gx8ndr2RE35xHLT+AxJT1W9yaC1hLmP78CtdQlevhdHotr0nYcpMlpdYok/TV
ZWMUUNuZLvqtgZ/WgXLZZvEyD5/NA4Cg4UPULy0A/Z3gDfVCEZLtkNaJIGMwAUQz
6+9zh5pLfMcBpLSlaTXOfvwFH0zaMvUgEhJPlZwW7THSlPfgSbGsp05lKGPVzxKP
C6d+tIfg7a2CEvzW7krC6ODk6+78z8FpB3K/Xl/dZFnqzpwX0/r1K6/nMxEkQJML
bwIDAQAB";

grant role tf_provisioner to user admin;

SELECT * 
FROM SNOWFLAKE.ACCOUNT_USAGE.GRANTS_TO_ROLES 
WHERE GRANTEE_NAME = 'tf_provisioner'
  AND DELETED_ON IS NULL;

show grants to role tf_provisioner;

revoke usage on database practice from role tf_provisioner;
revoke create schema on database practice from role tf_provisioner; 
show grants on database practice;

drop schema practice1;

use role accountadmin;
use database practice;


grant ownership on database practice to role tf_provisioner;

show grants on database practice;

use role tf_provisioner;

show grants to role tf_provisioner;

select current_user();

show grants on database practice_tf;

desc role tf_provisioner;


grant create database on account to role tf_provisioner;