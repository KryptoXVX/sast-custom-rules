# ruleid: glappsec_ci-job-token
ci_job_token

# ruleid: glappsec_ci-job-token
:ci_job_token_scope

# ruleid: glappsec_ci-job-token
Ci::JobTokenScopeType

# ruleid: glappsec_ci-job-token
append(key: 'CI_JOB_TOKEN', value: token.to_s, public: false, masked: true)

# ruleid: glappsec_ci-job-token
JobTokenScope

# ruleid: glappsec_ci-job-token
graphql_name 'CiJobTokenScopeAddProject'

# ruleid: glappsec_ci-job-token
ci_job_token_scope

# ruleid: glappsec_ci-job-token
::Ci::JobToken::Scope.new(project)

# ruleid: glappsec_ci-job-token
route_setting :authentication, job_token_allowed: true

# ruleid: glappsec_ci-job-token
password = request.headers['Job-Token']