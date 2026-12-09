# frozen_string_literal: true

# Generated from https://api.widar.com/openapi.json. Do not edit.

module Widar
  # Every operation: its method, path, path parameters and whether it takes no key.
  OPERATIONS = {
    "access_requests.create" => ["POST", "/v1/access_requests", [], false].freeze,
    "access_requests.deny" => ["POST", "/v1/access_requests/{access_request_id}/deny", ["access_request_id"], false].freeze,
    "access_requests.get" => ["GET", "/v1/access_requests/{access_request_id}", ["access_request_id"], false].freeze,
    "access_requests.grant" => ["POST", "/v1/access_requests/{access_request_id}/grant", ["access_request_id"], false].freeze,
    "access_requests.list" => ["GET", "/v1/access_requests", [], false].freeze,
    "access_requests.request" => ["POST", "/v1/public/trust_pages/{slug}/access_requests", ["slug"], true].freeze,
    "access_requests.revoke" => ["POST", "/v1/access_requests/{access_request_id}/revoke", ["access_request_id"], false].freeze,
    "accreditations.apply" => ["POST", "/v1/accreditations", [], false].freeze,
    "accreditations.get" => ["GET", "/v1/accreditations/{accreditation_id}", ["accreditation_id"], false].freeze,
    "accreditations.list" => ["GET", "/v1/accreditations", [], false].freeze,
    "accreditations.renew" => ["POST", "/v1/accreditations/{accreditation_id}/renew", ["accreditation_id"], false].freeze,
    "accreditations.reply" => ["POST", "/v1/accreditations/{accreditation_id}/messages", ["accreditation_id"], false].freeze,
    "accreditations.usage" => ["GET", "/v1/accreditations/usage", [], false].freeze,
    "addons.list" => ["GET", "/v1/billing/addons", [], false].freeze,
    "agent_payments.create" => ["POST", "/v1/agent_payments", [], false].freeze,
    "agent_payments.get" => ["GET", "/v1/agent_payments/{agent_payment_id}", ["agent_payment_id"], false].freeze,
    "agent_payments.list" => ["GET", "/v1/agent_payments", [], false].freeze,
    "agent_prompts.get" => ["GET", "/v1/agent_prompts/{name}", ["name"], false].freeze,
    "agent_prompts.list" => ["GET", "/v1/agent_prompts", [], false].freeze,
    "alert_rules.create" => ["POST", "/v1/alert_rules", [], false].freeze,
    "alert_rules.delete" => ["DELETE", "/v1/alert_rules/{alert_rule_id}", ["alert_rule_id"], false].freeze,
    "alert_rules.list" => ["GET", "/v1/alert_rules", [], false].freeze,
    "alert_rules.preview" => ["GET", "/v1/alert_rules/{alert_rule_id}/preview", ["alert_rule_id"], false].freeze,
    "alert_rules.update" => ["PATCH", "/v1/alert_rules/{alert_rule_id}", ["alert_rule_id"], false].freeze,
    "api_logs.get" => ["GET", "/v1/request_logs/{request_id}", ["request_id"], false].freeze,
    "api_logs.list" => ["GET", "/v1/request_logs", [], false].freeze,
    "assistant_actions.confirm" => ["POST", "/v1/assistant/actions/{action_id}/confirm", ["action_id"], false].freeze,
    "assistant_actions.reject" => ["POST", "/v1/assistant/actions/{action_id}/reject", ["action_id"], false].freeze,
    "attestation_measurements.create" => ["POST", "/v1/systems/{system_id}/attestation_measurements", ["system_id"], false].freeze,
    "attestation_measurements.delete" => ["DELETE", "/v1/systems/{system_id}/attestation_measurements/{measurement_id}", ["system_id", "measurement_id"], false].freeze,
    "attestation_measurements.list" => ["GET", "/v1/systems/{system_id}/attestation_measurements", ["system_id"], false].freeze,
    "attestations.create" => ["POST", "/v1/certificates/attestations", [], false].freeze,
    "badge.get" => ["GET", "/v1/badge", [], false].freeze,
    "badge.status" => ["GET", "/v1/public/badges/{badge_id}", ["badge_id"], true].freeze,
    "badge.update" => ["PATCH", "/v1/badge", [], false].freeze,
    "billing.get" => ["GET", "/v1/billing", [], false].freeze,
    "billing_activity.list" => ["GET", "/v1/billing/activity", [], false].freeze,
    "certificate_log.consistency_proof" => ["GET", "/v1/public/certificate_log/proofs/consistency", [], true].freeze,
    "certificate_log.get" => ["GET", "/v1/public/certificate_log/entries/{index}", ["index"], true].freeze,
    "certificate_log.head" => ["GET", "/v1/public/certificate_log/head", [], true].freeze,
    "certificate_log.inclusion_proof" => ["GET", "/v1/public/certificate_log/proofs/inclusion", [], true].freeze,
    "certificate_log.list" => ["GET", "/v1/public/certificate_log/entries", [], true].freeze,
    "certificates.attestation_nonce" => ["POST", "/v1/certificates/attestation_nonce", [], false].freeze,
    "certificates.create" => ["POST", "/v1/certificates", [], false].freeze,
    "certificates.download" => ["GET", "/v1/certificates/{certificate_id}/chain", ["certificate_id"], false].freeze,
    "certificates.get" => ["GET", "/v1/certificates/{certificate_id}", ["certificate_id"], false].freeze,
    "certificates.list" => ["GET", "/v1/certificates", [], false].freeze,
    "certificates.renew" => ["POST", "/v1/certificates/{certificate_id}/renew", ["certificate_id"], false].freeze,
    "certificates.revoke" => ["POST", "/v1/certificates/{certificate_id}/revoke", ["certificate_id"], false].freeze,
    "checkout_sessions.create" => ["POST", "/v1/checkout_sessions", [], false].freeze,
    "classifications.create" => ["POST", "/v1/classifications", [], false].freeze,
    "compliance.export" => ["GET", "/v1/compliance/export", [], false].freeze,
    "compliance.get" => ["GET", "/v1/compliance", [], false].freeze,
    "compliance_alerts.acknowledge" => ["POST", "/v1/compliance/alerts/{compliance_alert_id}/acknowledge", ["compliance_alert_id"], false].freeze,
    "compliance_alerts.list" => ["GET", "/v1/compliance/alerts", [], false].freeze,
    "compliance_checks.get" => ["GET", "/v1/compliance/checks/{compliance_check_id}", ["compliance_check_id"], false].freeze,
    "compliance_checks.list" => ["GET", "/v1/compliance/checks", [], false].freeze,
    "compliance_checks.run" => ["POST", "/v1/compliance/checks/{compliance_check_id}/run", ["compliance_check_id"], false].freeze,
    "compliance_checks.update" => ["PATCH", "/v1/compliance/checks/{compliance_check_id}", ["compliance_check_id"], false].freeze,
    "compliance_packs.list" => ["GET", "/v1/compliance/packs", [], false].freeze,
    "compliance_packs.update" => ["PATCH", "/v1/compliance/packs/{system_id}", ["system_id"], false].freeze,
    "compliance_tasks.close" => ["POST", "/v1/compliance/tasks/{compliance_task_id}/close", ["compliance_task_id"], false].freeze,
    "compliance_tasks.list" => ["GET", "/v1/compliance/tasks", [], false].freeze,
    "compliance_tasks.update" => ["PATCH", "/v1/compliance/tasks/{compliance_task_id}", ["compliance_task_id"], false].freeze,
    "connections.disconnect" => ["DELETE", "/v1/connections/{connection_id}", ["connection_id"], false].freeze,
    "connections.list" => ["GET", "/v1/connections", [], false].freeze,
    "conversations.ask" => ["POST", "/v1/assistant/messages", [], false].freeze,
    "conversations.delete" => ["DELETE", "/v1/assistant/conversations/{conversation_id}", ["conversation_id"], false].freeze,
    "conversations.get" => ["GET", "/v1/assistant/conversations/{conversation_id}", ["conversation_id"], false].freeze,
    "conversations.list" => ["GET", "/v1/assistant/conversations", [], false].freeze,
    "conversations.save" => ["PUT", "/v1/assistant/conversations/{conversation_id}", ["conversation_id"], false].freeze,
    "credit.buy" => ["POST", "/v1/credit", [], true].freeze,
    "detection_membership.get" => ["GET", "/v1/detection_membership", [], false].freeze,
    "detection_membership.join" => ["POST", "/v1/detection_membership/join", [], false].freeze,
    "detection_membership.leave" => ["POST", "/v1/detection_membership/leave", [], false].freeze,
    "detection_membership.update" => ["PATCH", "/v1/detection_membership", [], false].freeze,
    "detection_settings.get" => ["GET", "/v1/settings/detection", [], false].freeze,
    "disclosure_kits.assets" => ["GET", "/v1/systems/{system_id}/disclosure_kit/assets", ["system_id"], false].freeze,
    "disclosure_kits.get" => ["GET", "/v1/systems/{system}/disclosure_kit", ["system"], false].freeze,
    "disclosure_kits.update" => ["PATCH", "/v1/systems/{system}/disclosure_kit", ["system"], false].freeze,
    "disclosure_labels.list" => ["GET", "/v1/public/disclosure/labels", [], true].freeze,
    "domains.create" => ["POST", "/v1/domains", [], false].freeze,
    "domains.delete" => ["DELETE", "/v1/domains/{domain_id}", ["domain_id"], false].freeze,
    "domains.get" => ["GET", "/v1/domains/{domain_id}", ["domain_id"], false].freeze,
    "domains.list" => ["GET", "/v1/domains", [], false].freeze,
    "domains.validate" => ["POST", "/v1/domains/{domain_id}/validate", ["domain_id"], false].freeze,
    "downloads.list" => ["GET", "/v1/downloads", [], false].freeze,
    "enrolment_tokens.create" => ["POST", "/v1/systems/{system}/enrolment_tokens", ["system"], false].freeze,
    "enrolment_tokens.list" => ["GET", "/v1/enrolment_tokens", [], false].freeze,
    "enrolment_tokens.revoke" => ["POST", "/v1/enrolment_tokens/{enrolment_token_id}/revoke", ["enrolment_token_id"], false].freeze,
    "event_types.list" => ["GET", "/v1/event_types", [], false].freeze,
    "events.get" => ["GET", "/v1/events/{event_id}", ["event_id"], false].freeze,
    "events.list" => ["GET", "/v1/events", [], false].freeze,
    "events.stream" => ["GET", "/v1/realtime", [], false].freeze,
    "evidence_packs.compare" => ["GET", "/v1/evidence_packs/{evidence_pack_id}/compare", ["evidence_pack_id"], false].freeze,
    "evidence_packs.compare_versions" => ["GET", "/v1/systems/{system_id}/evidence_packs/compare", ["system_id"], false].freeze,
    "evidence_packs.download" => ["GET", "/v1/evidence_packs/{evidence_pack_id}/download", ["evidence_pack_id"], false].freeze,
    "evidence_packs.generate" => ["POST", "/v1/systems/{system}/evidence_packs/generate", ["system"], false].freeze,
    "evidence_packs.get" => ["GET", "/v1/evidence_packs/{evidence_pack_id}", ["evidence_pack_id"], false].freeze,
    "evidence_packs.list" => ["GET", "/v1/evidence_packs", [], false].freeze,
    "evidence_packs.list_versions" => ["GET", "/v1/systems/{system}/evidence_packs", ["system"], false].freeze,
    "evidence_packs.share" => ["POST", "/v1/evidence_packs/{evidence_pack_id}/share", ["evidence_pack_id"], false].freeze,
    "evidence_record.download" => ["GET", "/v1/systems/{system}/evidence_record/download", ["system"], false].freeze,
    "evidence_record.get" => ["GET", "/v1/systems/{system}/evidence_record", ["system"], false].freeze,
    "evidence_record.share" => ["POST", "/v1/systems/{system}/evidence_record/share", ["system"], false].freeze,
    "evidence_shares.list" => ["GET", "/v1/evidence_packs/{evidence_pack_id}/shares", ["evidence_pack_id"], false].freeze,
    "evidence_shares.open" => ["GET", "/v1/public/shares/{token}", ["token"], true].freeze,
    "evidence_shares.revoke" => ["POST", "/v1/evidence_packs/{evidence_pack_id}/shares/{share_id}/revoke", ["evidence_pack_id", "share_id"], false].freeze,
    "evidence_shares.view" => ["GET", "/v1/public/shares/{token}/view", ["token"], true].freeze,
    "external_schemes.list" => ["GET", "/v1/external_schemes", [], false].freeze,
    "external_schemes.list_public" => ["GET", "/v1/public/external_schemes", [], true].freeze,
    "held_items.list" => ["GET", "/v1/billing/held_items", [], false].freeze,
    "hosted_manifests.get" => ["GET", "/v1/public/manifests/{public_id}", ["public_id"], true].freeze,
    "install_manifests.create" => ["POST", "/v1/installs/{install_id}/manifests", ["install_id"], true].freeze,
    "install_signatures.create" => ["POST", "/v1/installs/{install_id}/signatures", ["install_id"], true].freeze,
    "installs.enrol" => ["POST", "/v1/installs/enrol", [], true].freeze,
    "installs.get" => ["GET", "/v1/installs/{install_id}", ["install_id"], false].freeze,
    "installs.keys" => ["GET", "/v1/installs/{install_id}/keys", ["install_id"], true].freeze,
    "installs.list" => ["GET", "/v1/installs", [], false].freeze,
    "installs.records" => ["POST", "/v1/installs/{install_id}/records", ["install_id"], true].freeze,
    "installs.register" => ["POST", "/v1/installs", [], true].freeze,
    "installs.report" => ["POST", "/v1/installs/{install_id}/reports", ["install_id"], true].freeze,
    "interop_verifications.create" => ["POST", "/v1/public/interop/verifications", [], true].freeze,
    "invites.list" => ["GET", "/v1/invites", [], false].freeze,
    "key_check.get" => ["GET", "/v1/key_check", [], false].freeze,
    "keys.create" => ["POST", "/v1/keys", [], false].freeze,
    "keys.list" => ["GET", "/v1/keys", [], false].freeze,
    "keys.revoke" => ["DELETE", "/v1/keys/{key_id}", ["key_id"], false].freeze,
    "keys.roll" => ["POST", "/v1/keys/{key_id}/roll", ["key_id"], false].freeze,
    "keys.update" => ["PATCH", "/v1/keys/{key_id}", ["key_id"], false].freeze,
    "legal_entity.get" => ["GET", "/v1/legal_entity", [], false].freeze,
    "legal_entity.submit" => ["POST", "/v1/legal_entity/submit", [], false].freeze,
    "legal_entity.update" => ["PATCH", "/v1/legal_entity", [], false].freeze,
    "legal_entity.withdraw" => ["POST", "/v1/legal_entity/withdraw", [], false].freeze,
    "legal_entity_messages.reply" => ["POST", "/v1/legal_entity/messages", [], false].freeze,
    "licensees.create" => ["POST", "/v1/systems/{system_id}/licensees", ["system_id"], false].freeze,
    "licensees.list" => ["GET", "/v1/systems/{system_id}/licensees", ["system_id"], false].freeze,
    "manifests.create" => ["POST", "/v1/manifests", [], false].freeze,
    "manifests.download" => ["GET", "/v1/manifests/{manifest_id}/c2pa", ["manifest_id"], false].freeze,
    "manifests.get" => ["GET", "/v1/manifests/{manifest_id}", ["manifest_id"], false].freeze,
    "mark_records.get" => ["GET", "/v1/mark_records/{mark_record_id}", ["mark_record_id"], false].freeze,
    "mark_records.list" => ["GET", "/v1/mark_records", [], false].freeze,
    "marking.export" => ["GET", "/v1/marking/export", [], false].freeze,
    "marking_batches.create" => ["POST", "/v1/marking_batches", [], false].freeze,
    "marking_batches.download" => ["GET", "/v1/marking_batches/{marking_batch_id}/download", ["marking_batch_id"], false].freeze,
    "marking_batches.get" => ["GET", "/v1/marking_batches/{marking_batch_id}", ["marking_batch_id"], false].freeze,
    "marking_batches.list" => ["GET", "/v1/marking_batches", [], false].freeze,
    "marking_failures.get" => ["GET", "/v1/marking_failures/{failure_id}", ["failure_id"], false].freeze,
    "marking_failures.list" => ["GET", "/v1/marking_failures", [], false].freeze,
    "marking_failures.resolve" => ["POST", "/v1/marking_failures/{marking_failure_id}/resolve", ["marking_failure_id"], false].freeze,
    "marking_stats.get" => ["GET", "/v1/marking/stats", [], false].freeze,
    "markings.create" => ["POST", "/v1/markings", [], false].freeze,
    "mcp_server.get" => ["GET", "/v1/mcp_server", [], false].freeze,
    "member_listing.get" => ["GET", "/v1/member_listing", [], false].freeze,
    "member_listing.publish" => ["POST", "/v1/member_listing/publish", [], false].freeze,
    "member_listing.submit" => ["POST", "/v1/member_listing/submit", [], false].freeze,
    "member_listing.unpublish" => ["POST", "/v1/member_listing/unpublish", [], false].freeze,
    "member_listing.update" => ["PATCH", "/v1/member_listing", [], false].freeze,
    "member_listing.withdraw" => ["POST", "/v1/member_listing/withdraw", [], false].freeze,
    "member_sign_ins.list" => ["GET", "/v1/members/sign_ins", [], false].freeze,
    "members.get" => ["GET", "/v1/public/members/{slug}", ["slug"], true].freeze,
    "members.list" => ["GET", "/v1/public/members", [], true].freeze,
    "overview.get" => ["GET", "/v1/overview", [], false].freeze,
    "partner_brand.get" => ["GET", "/v1/partner/brand", [], false].freeze,
    "partner_brand.update" => ["PATCH", "/v1/partner/brand", [], false].freeze,
    "partner_revenue_share.get" => ["GET", "/v1/partner/revenue_share", [], false].freeze,
    "partner_revenue_share.statement" => ["GET", "/v1/partner/revenue_share/{period}/statement", ["period"], false].freeze,
    "partner_workspaces.create" => ["POST", "/v1/partner/workspaces", [], false].freeze,
    "partner_workspaces.get" => ["GET", "/v1/partner/workspaces/{workspace_id}", ["workspace_id"], false].freeze,
    "partner_workspaces.list" => ["GET", "/v1/partner/workspaces", [], false].freeze,
    "partner_workspaces.resume" => ["POST", "/v1/partner/workspaces/{workspace_id}/resume", ["workspace_id"], false].freeze,
    "partner_workspaces.suspend" => ["POST", "/v1/partner/workspaces/{workspace_id}/suspend", ["workspace_id"], false].freeze,
    "plan.change" => ["POST", "/v1/billing/plan", [], false].freeze,
    "plan.preview" => ["GET", "/v1/billing/plan/preview", [], false].freeze,
    "plans.list" => ["GET", "/v1/plans", [], true].freeze,
    "plugin_keys.create" => ["POST", "/v1/plugin_keys", [], false].freeze,
    "plugin_keys.list" => ["GET", "/v1/plugin_keys", [], false].freeze,
    "plugin_keys.revoke" => ["POST", "/v1/plugin_keys/{plugin_key_id}/revoke", ["plugin_key_id"], false].freeze,
    "plugin_keys.roll" => ["POST", "/v1/plugin_keys/{plugin_key_id}/roll", ["plugin_key_id"], false].freeze,
    "policies.compare" => ["GET", "/v1/systems/{system}/policies/compare", ["system"], false].freeze,
    "policies.create" => ["POST", "/v1/systems/{system}/policies", ["system"], false].freeze,
    "policies.discard" => ["DELETE", "/v1/policies/{policy_id}", ["policy_id"], false].freeze,
    "policies.get" => ["GET", "/v1/policies/{policie_id}", ["policie_id"], false].freeze,
    "policies.list" => ["GET", "/v1/systems/{system}/policies", ["system"], false].freeze,
    "policies.publish" => ["POST", "/v1/policies/{policy_id}/publish", ["policy_id"], false].freeze,
    "policies.update" => ["PATCH", "/v1/policies/{policy_id}", ["policy_id"], false].freeze,
    "public_verifications.create" => ["POST", "/v1/public/verifications", [], true].freeze,
    "public_verifications.feedback" => ["POST", "/v1/public/verifications/{verification_id}/feedback", ["verification_id"], true].freeze,
    "public_verifications.result" => ["GET", "/v1/public/verifications/{verification_id}/result", ["verification_id"], true].freeze,
    "public_verify_pages.get" => ["GET", "/v1/public/verify_pages/{slug}", ["slug"], true].freeze,
    "realtime.create_token" => ["POST", "/v1/realtime/tokens", [], false].freeze,
    "receipts.download" => ["GET", "/v1/receipts/{receipt_id}/file", ["receipt_id"], false].freeze,
    "receipts.get" => ["GET", "/v1/receipts/{receipt_id}", ["receipt_id"], false].freeze,
    "receipts.list" => ["GET", "/v1/receipts", [], false].freeze,
    "recover.algorithms" => ["GET", "/c2pa/softbinding/services/supportedAlgorithms", [], true].freeze,
    "recover.by_binding" => ["POST", "/c2pa/softbinding/matches/byBinding", [], false].freeze,
    "recover.by_binding_query" => ["GET", "/c2pa/softbinding/matches/byBinding", [], false].freeze,
    "recover.by_content" => ["POST", "/c2pa/softbinding/matches/byContent", [], true].freeze,
    "recover.manifest" => ["GET", "/c2pa/softbinding/manifests/{manifestId}", ["manifestId"], true].freeze,
    "renewal_agents.list" => ["GET", "/v1/renewal_agents", [], false].freeze,
    "route_reports.create" => ["POST", "/v1/routes/{route_id}/reports", ["route_id"], false].freeze,
    "routes.capability_record" => ["GET", "/v1/public/routes/{workspace}", ["workspace"], true].freeze,
    "routes.create" => ["POST", "/v1/routes", [], false].freeze,
    "routes.delete" => ["DELETE", "/v1/routes/{route_id}", ["route_id"], false].freeze,
    "routes.eligible" => ["GET", "/v1/routes/eligible", [], false].freeze,
    "routes.export" => ["GET", "/v1/routes/export", [], false].freeze,
    "routes.get" => ["GET", "/v1/routes/{route_id}", ["route_id"], false].freeze,
    "routes.import" => ["POST", "/v1/routes/import", [], false].freeze,
    "routes.list" => ["GET", "/v1/routes", [], false].freeze,
    "routes.update" => ["PATCH", "/v1/routes/{route_id}", ["route_id"], false].freeze,
    "routes.verify" => ["POST", "/v1/routes/{route_id}/verify", ["route_id"], false].freeze,
    "sales_meetings.list" => ["GET", "/v1/sales_meetings", [], false].freeze,
    "sales_meetings.slots" => ["GET", "/v1/sales_meetings/slots", [], false].freeze,
    "search.query" => ["GET", "/v1/search", [], false].freeze,
    "settings_certificates.get" => ["GET", "/v1/settings/certificates", [], false].freeze,
    "settings_certificates.update" => ["PATCH", "/v1/settings/certificates", [], false].freeze,
    "settings_classify.get" => ["GET", "/v1/settings/classify", [], false].freeze,
    "settings_classify.update" => ["PATCH", "/v1/settings/classify", [], false].freeze,
    "settings_data.get" => ["GET", "/v1/settings/data", [], false].freeze,
    "settings_disclose.get" => ["GET", "/v1/settings/disclose", [], false].freeze,
    "settings_disclose.update" => ["PATCH", "/v1/settings/disclose", [], false].freeze,
    "settings_documents.get" => ["GET", "/v1/settings/documents", [], false].freeze,
    "settings_documents.update" => ["PATCH", "/v1/settings/documents", [], false].freeze,
    "settings_general.get" => ["GET", "/v1/settings/general", [], false].freeze,
    "settings_marking.get" => ["GET", "/v1/settings/marking", [], false].freeze,
    "settings_marking.update" => ["PATCH", "/v1/settings/marking", [], false].freeze,
    "settings_notifications.get" => ["GET", "/v1/settings/notifications", [], false].freeze,
    "settings_notifications.update" => ["PATCH", "/v1/settings/notifications", [], false].freeze,
    "settings_security.get" => ["GET", "/v1/settings/security", [], false].freeze,
    "settings_security.test" => ["POST", "/v1/settings/security/test", [], false].freeze,
    "settings_security.update" => ["PATCH", "/v1/settings/security", [], false].freeze,
    "settings_uses.get" => ["GET", "/v1/settings/uses", [], false].freeze,
    "settings_uses.update" => ["PATCH", "/v1/settings/uses", [], false].freeze,
    "settings_verify_pages.get" => ["GET", "/v1/settings/verify_pages", [], false].freeze,
    "settings_verify_pages.update" => ["PATCH", "/v1/settings/verify_pages", [], false].freeze,
    "setup.update" => ["PATCH", "/v1/setup", [], false].freeze,
    "setup_steps.dismiss" => ["POST", "/v1/overview/setup/{step}/dismiss", ["step"], false].freeze,
    "setup_steps.restore" => ["POST", "/v1/overview/setup/{step}/restore", ["step"], false].freeze,
    "shared_results.get" => ["GET", "/v1/public/shared_results/{slug}", ["slug"], true].freeze,
    "signatures.create" => ["POST", "/v1/signatures", [], false].freeze,
    "signed_documents.get" => ["GET", "/v1/signed_documents/{signed_document_id}", ["signed_document_id"], false].freeze,
    "signing_log.export" => ["GET", "/v1/signing_log/export", [], false].freeze,
    "signing_log.list" => ["GET", "/v1/signing_log", [], false].freeze,
    "signups.create" => ["POST", "/v1/signups", [], true].freeze,
    "signups.verify" => ["POST", "/v1/signups/{signup_id}/verify", ["signup_id"], true].freeze,
    "sso.discover" => ["GET", "/v1/sso/discover", [], true].freeze,
    "sso.start" => ["POST", "/v1/sso/start", [], true].freeze,
    "sso_sign_ins.list" => ["GET", "/v1/settings/security/sign_ins", [], false].freeze,
    "support_tickets.create" => ["POST", "/v1/support/tickets", [], false].freeze,
    "support_tickets.list" => ["GET", "/v1/support/tickets", [], false].freeze,
    "systems.create" => ["POST", "/v1/systems", [], false].freeze,
    "systems.get" => ["GET", "/v1/systems/{system_id}", ["system_id"], false].freeze,
    "systems.list" => ["GET", "/v1/systems", [], false].freeze,
    "systems.retire" => ["POST", "/v1/systems/{system_id}/retire", ["system_id"], false].freeze,
    "systems.submit_validation" => ["POST", "/v1/systems/{system_id}/submit_validation", ["system_id"], false].freeze,
    "systems.update" => ["PATCH", "/v1/systems/{system_id}", ["system_id"], false].freeze,
    "test_runs.create" => ["POST", "/v1/systems/{system}/test_runs", ["system"], false].freeze,
    "test_runs.get" => ["GET", "/v1/test_runs/{test_run_id}", ["test_run_id"], false].freeze,
    "test_runs.list" => ["GET", "/v1/systems/{system}/test_runs", ["system"], false].freeze,
    "test_triggers.create" => ["POST", "/v1/test_triggers", [], false].freeze,
    "timestamp_authority.get" => ["GET", "/v1/timestamp_authority", [], false].freeze,
    "timestamps.create" => ["POST", "/v1/timestamps", [], false].freeze,
    "timestamps.get" => ["GET", "/v1/timestamps/{timestamp_id}", ["timestamp_id"], false].freeze,
    "timestamps.list" => ["GET", "/v1/timestamps", [], false].freeze,
    "timestamps.token" => ["GET", "/v1/timestamps/{timestamp_id}/token", ["timestamp_id"], false].freeze,
    "timestamps.verify" => ["POST", "/v1/timestamps/verify", [], false].freeze,
    "trust_page.get" => ["GET", "/v1/trust_page", [], false].freeze,
    "trust_page.publish" => ["POST", "/v1/trust_page/publish", [], false].freeze,
    "trust_page.unpublish" => ["POST", "/v1/trust_page/unpublish", [], false].freeze,
    "trust_page.update" => ["PATCH", "/v1/trust_page", [], false].freeze,
    "trust_pages.get" => ["GET", "/v1/public/trust_pages/{slug}", ["slug"], true].freeze,
    "tsa_certificates.list" => ["GET", "/v1/tsa_certificates", [], false].freeze,
    "tsa_credentials.create" => ["POST", "/v1/tsa_credentials", [], false].freeze,
    "tsa_credentials.list" => ["GET", "/v1/tsa_credentials", [], false].freeze,
    "tsa_credentials.revoke" => ["POST", "/v1/tsa_credentials/{tsa_credential_id}/revoke", ["tsa_credential_id"], false].freeze,
    "upgrade_requests.list" => ["GET", "/v1/upgrade_requests", [], false].freeze,
    "uploads.create" => ["POST", "/v1/uploads", [], false].freeze,
    "uploads.get" => ["GET", "/v1/uploads/{upload_id}", ["upload_id"], false].freeze,
    "usage.get" => ["GET", "/v1/usage", [], false].freeze,
    "verifications.create" => ["POST", "/v1/verifications", [], false].freeze,
    "verifications.export" => ["GET", "/v1/verifications/export", [], false].freeze,
    "verifications.get" => ["GET", "/v1/verifications/{verification_id}", ["verification_id"], false].freeze,
    "verifications.list" => ["GET", "/v1/verifications", [], false].freeze,
    "verifications.result" => ["GET", "/v1/verifications/{verification_id}/result", ["verification_id"], false].freeze,
    "verifications.share" => ["POST", "/v1/verifications/{verification_id}/share", ["verification_id"], false].freeze,
    "verifications.unshare" => ["DELETE", "/v1/verifications/{verification_id}/share", ["verification_id"], false].freeze,
    "verifications.update" => ["PATCH", "/v1/verifications/{verification_id}", ["verification_id"], false].freeze,
    "verify_page_feedback.list" => ["GET", "/v1/verify_pages/{verify_page_id}/feedback", ["verify_page_id"], false].freeze,
    "verify_page_feedback.review" => ["POST", "/v1/verify_pages/{verify_page_id}/feedback/{feedback_id}/review", ["verify_page_id", "feedback_id"], false].freeze,
    "verify_pages.check" => ["POST", "/v1/public/verify_pages/{slug}/verifications", ["slug"], true].freeze,
    "verify_pages.create" => ["POST", "/v1/verify_pages", [], false].freeze,
    "verify_pages.get" => ["GET", "/v1/verify_pages/{verify_page_id}", ["verify_page_id"], false].freeze,
    "verify_pages.list" => ["GET", "/v1/verify_pages", [], false].freeze,
    "verify_pages.publish" => ["POST", "/v1/verify_pages/{verify_page_id}/publish", ["verify_page_id"], false].freeze,
    "verify_pages.unpublish" => ["POST", "/v1/verify_pages/{verify_page_id}/unpublish", ["verify_page_id"], false].freeze,
    "verify_pages.update" => ["PATCH", "/v1/verify_pages/{verify_page_id}", ["verify_page_id"], false].freeze,
    "watermark_keys.get" => ["GET", "/v1/watermark_keys/{watermark_key_id}", ["watermark_key_id"], false].freeze,
    "watermark_keys.import" => ["POST", "/v1/watermark_keys/import", [], false].freeze,
    "watermark_keys.import_registered" => ["POST", "/v1/watermark_keys/{watermark_key_id}/import", ["watermark_key_id"], false].freeze,
    "watermark_keys.list" => ["GET", "/v1/systems/{system}/watermark_keys", ["system"], false].freeze,
    "watermark_keys.list_imported" => ["GET", "/v1/watermark_keys", [], false].freeze,
    "watermark_keys.register" => ["POST", "/v1/watermark_keys/register", [], false].freeze,
    "watermark_keys.reply" => ["POST", "/v1/watermark_keys/{watermark_key_id}/messages", ["watermark_key_id"], false].freeze,
    "watermark_keys.rotate" => ["POST", "/v1/watermark_keys/{watermark_key_id}/rotate", ["watermark_key_id"], false].freeze,
    "watermark_keys.send_material" => ["POST", "/v1/watermark_keys/{watermark_key_id}/material", ["watermark_key_id"], false].freeze,
    "watermark_keys.withdraw" => ["POST", "/v1/watermark_keys/{watermark_key_id}/withdraw", ["watermark_key_id"], false].freeze,
    "webhook_deliveries.get" => ["GET", "/v1/webhook_deliveries/{delivery_id}", ["delivery_id"], false].freeze,
    "webhook_deliveries.list" => ["GET", "/v1/webhook_deliveries", [], false].freeze,
    "webhook_deliveries.resend" => ["POST", "/v1/webhook_deliveries/{delivery_id}/resend", ["delivery_id"], false].freeze,
    "webhook_inbox.clear" => ["DELETE", "/v1/webhook_inbox/requests", [], false].freeze,
    "webhook_inbox.get" => ["GET", "/v1/webhook_inbox", [], false].freeze,
    "webhooks.create" => ["POST", "/v1/webhook_endpoints", [], false].freeze,
    "webhooks.delete" => ["DELETE", "/v1/webhook_endpoints/{endpoint_id}", ["endpoint_id"], false].freeze,
    "webhooks.get" => ["GET", "/v1/webhook_endpoints/{endpoint_id}", ["endpoint_id"], false].freeze,
    "webhooks.health" => ["GET", "/v1/webhook_endpoints/health", [], false].freeze,
    "webhooks.list" => ["GET", "/v1/webhook_endpoints", [], false].freeze,
    "webhooks.public_key" => ["GET", "/v1/webhooks/public_key", [], true].freeze,
    "webhooks.recover" => ["POST", "/v1/webhook_endpoints/{endpoint_id}/recover", ["endpoint_id"], false].freeze,
    "webhooks.roll_secret" => ["POST", "/v1/webhook_endpoints/{endpoint_id}/roll_secret", ["endpoint_id"], false].freeze,
    "webhooks.test" => ["POST", "/v1/webhook_endpoints/{endpoint_id}/test", ["endpoint_id"], false].freeze,
    "webhooks.update" => ["PATCH", "/v1/webhook_endpoints/{endpoint_id}", ["endpoint_id"], false].freeze,
    "workspace.get" => ["GET", "/v1/workspace", [], false].freeze,
    "workspace_members.list" => ["GET", "/v1/members", [], false].freeze,
  }.freeze

  # The +access_requests+ operations.
  class AccessRequests < Resource
    # Ask for trust page documents: +POST /v1/access_requests+, +params+ in the body.
    def create(params = nil, **options)
      call("access_requests.create", [], params, options)
    end

    # Deny an access request: +POST /v1/access_requests/{access_request_id}/deny+, +params+ in the body.
    def deny(access_request_id, params = nil, **options)
      call("access_requests.deny", [access_request_id], params, options)
    end

    # Get an access request: +GET /v1/access_requests/{access_request_id}+, +params+ in the query.
    def get(access_request_id, params = nil, **options)
      call("access_requests.get", [access_request_id], params, options)
    end

    # Grant an access request: +POST /v1/access_requests/{access_request_id}/grant+, +params+ in the body.
    def grant(access_request_id, params = nil, **options)
      call("access_requests.grant", [access_request_id], params, options)
    end

    # List access requests: +GET /v1/access_requests+, +params+ in the query.
    def list(params = nil, **options)
      call("access_requests.list", [], params, options)
    end

    # Request trust page documents: +POST /v1/public/trust_pages/{slug}/access_requests+, +params+ in the body.
    def request(slug, params = nil, **options)
      call("access_requests.request", [slug], params, options)
    end

    # Revoke a grant: +POST /v1/access_requests/{access_request_id}/revoke+, +params+ in the body.
    def revoke(access_request_id, params = nil, **options)
      call("access_requests.revoke", [access_request_id], params, options)
    end
  end

  # The +accreditations+ operations.
  class Accreditations < Resource
    # Apply for accreditation: +POST /v1/accreditations+, +params+ in the body.
    def apply(params = nil, **options)
      call("accreditations.apply", [], params, options)
    end

    # Get an accreditation: +GET /v1/accreditations/{accreditation_id}+, +params+ in the query.
    def get(accreditation_id, params = nil, **options)
      call("accreditations.get", [accreditation_id], params, options)
    end

    # List accreditations: +GET /v1/accreditations+, +params+ in the query.
    def list(params = nil, **options)
      call("accreditations.list", [], params, options)
    end

    # Renew an accreditation: +POST /v1/accreditations/{accreditation_id}/renew+, +params+ in the body.
    def renew(accreditation_id, params = nil, **options)
      call("accreditations.renew", [accreditation_id], params, options)
    end

    # Answer staff: +POST /v1/accreditations/{accreditation_id}/messages+, +params+ in the body.
    def reply(accreditation_id, params = nil, **options)
      call("accreditations.reply", [accreditation_id], params, options)
    end

    # Read the fact-checker limits: +GET /v1/accreditations/usage+, +params+ in the query.
    def usage(params = nil, **options)
      call("accreditations.usage", [], params, options)
    end
  end

  # The +addons+ operations.
  class Addons < Resource
    # List the add-ons: +GET /v1/billing/addons+, +params+ in the query.
    def list(params = nil, **options)
      call("addons.list", [], params, options)
    end
  end

  # The +agent_payments+ operations.
  class AgentPayments < Resource
    # Pay with a shared payment token: +POST /v1/agent_payments+, +params+ in the body.
    def create(params = nil, **options)
      call("agent_payments.create", [], params, options)
    end

    # Get an agent payment: +GET /v1/agent_payments/{agent_payment_id}+, +params+ in the query.
    def get(agent_payment_id, params = nil, **options)
      call("agent_payments.get", [agent_payment_id], params, options)
    end

    # List agent payments: +GET /v1/agent_payments+, +params+ in the query.
    def list(params = nil, **options)
      call("agent_payments.list", [], params, options)
    end
  end

  # The +agent_prompts+ operations.
  class AgentPrompts < Resource
    # Read an agent prompt: +GET /v1/agent_prompts/{name}+, +params+ in the query.
    def get(name, params = nil, **options)
      call("agent_prompts.get", [name], params, options)
    end

    # List the agent prompts: +GET /v1/agent_prompts+, +params+ in the query.
    def list(params = nil, **options)
      call("agent_prompts.list", [], params, options)
    end
  end

  # The +alert_rules+ operations.
  class AlertRules < Resource
    # Add an alert rule: +POST /v1/alert_rules+, +params+ in the body.
    def create(params = nil, **options)
      call("alert_rules.create", [], params, options)
    end

    # Delete an alert rule: +DELETE /v1/alert_rules/{alert_rule_id}+, +params+ in the query.
    def delete(alert_rule_id, params = nil, **options)
      call("alert_rules.delete", [alert_rule_id], params, options)
    end

    # List the alert rules: +GET /v1/alert_rules+, +params+ in the query.
    def list(params = nil, **options)
      call("alert_rules.list", [], params, options)
    end

    # Preview an alert's email: +GET /v1/alert_rules/{alert_rule_id}/preview+, +params+ in the query.
    def preview(alert_rule_id, params = nil, **options)
      call("alert_rules.preview", [alert_rule_id], params, options)
    end

    # Change an alert rule: +PATCH /v1/alert_rules/{alert_rule_id}+, +params+ in the body.
    def update(alert_rule_id, params = nil, **options)
      call("alert_rules.update", [alert_rule_id], params, options)
    end
  end

  # The +api_logs+ operations.
  class ApiLogs < Resource
    # Read an API request: +GET /v1/request_logs/{request_id}+, +params+ in the query.
    def get(request_id, params = nil, **options)
      call("api_logs.get", [request_id], params, options)
    end

    # List API requests: +GET /v1/request_logs+, +params+ in the query.
    def list(params = nil, **options)
      call("api_logs.list", [], params, options)
    end
  end

  # The +assistant_actions+ operations.
  class AssistantActions < Resource
    # Confirm a proposed action: +POST /v1/assistant/actions/{action_id}/confirm+, +params+ in the body.
    def confirm(action_id, params = nil, **options)
      call("assistant_actions.confirm", [action_id], params, options)
    end

    # Reject a proposed action: +POST /v1/assistant/actions/{action_id}/reject+, +params+ in the body.
    def reject(action_id, params = nil, **options)
      call("assistant_actions.reject", [action_id], params, options)
    end
  end

  # The +attestation_measurements+ operations.
  class AttestationMeasurements < Resource
    # Register platform software for Level 2: +POST /v1/systems/{system_id}/attestation_measurements+, +params+ in the body.
    def create(system_id, params = nil, **options)
      call("attestation_measurements.create", [system_id], params, options)
    end

    # Remove platform software for Level 2: +DELETE /v1/systems/{system_id}/attestation_measurements/{measurement_id}+, +params+ in the query.
    def delete(system_id, measurement_id, params = nil, **options)
      call("attestation_measurements.delete", [system_id, measurement_id], params, options)
    end

    # List platform software for Level 2: +GET /v1/systems/{system_id}/attestation_measurements+, +params+ in the query.
    def list(system_id, params = nil, **options)
      call("attestation_measurements.list", [system_id], params, options)
    end
  end

  # The +attestations+ operations.
  class Attestations < Resource
    # Send Level 2 proof ahead: +POST /v1/certificates/attestations+, +params+ in the body.
    def create(params = nil, **options)
      call("attestations.create", [], params, options)
    end
  end

  # The +badge+ operations.
  class Badge < Resource
    # Read the badge: +GET /v1/badge+, +params+ in the query.
    def get(params = nil, **options)
      call("badge.get", [], params, options)
    end

    # Read a badge's live state: +GET /v1/public/badges/{badge_id}+, +params+ in the query.
    def status(badge_id, params = nil, **options)
      call("badge.status", [badge_id], params, options)
    end

    # Change the badge: +PATCH /v1/badge+, +params+ in the body.
    def update(params = nil, **options)
      call("badge.update", [], params, options)
    end
  end

  # The +billing+ operations.
  class Billing < Resource
    # Read billing and plan: +GET /v1/billing+, +params+ in the query.
    def get(params = nil, **options)
      call("billing.get", [], params, options)
    end
  end

  # The +billing_activity+ operations.
  class BillingActivity < Resource
    # List changes to billing: +GET /v1/billing/activity+, +params+ in the query.
    def list(params = nil, **options)
      call("billing_activity.list", [], params, options)
    end
  end

  # The +certificate_log+ operations.
  class CertificateLog < Resource
    # Prove the log only grew: +GET /v1/public/certificate_log/proofs/consistency+, +params+ in the query.
    def consistency_proof(params = nil, **options)
      call("certificate_log.consistency_proof", [], params, options)
    end

    # Get a log entry: +GET /v1/public/certificate_log/entries/{index}+, +params+ in the query.
    def get(index, params = nil, **options)
      call("certificate_log.get", [index], params, options)
    end

    # Read the signed tree head: +GET /v1/public/certificate_log/head+, +params+ in the query.
    def head(params = nil, **options)
      call("certificate_log.head", [], params, options)
    end

    # Prove an entry is in the log: +GET /v1/public/certificate_log/proofs/inclusion+, +params+ in the query.
    def inclusion_proof(params = nil, **options)
      call("certificate_log.inclusion_proof", [], params, options)
    end

    # Search the certificate log: +GET /v1/public/certificate_log/entries+, +params+ in the query.
    def list(params = nil, **options)
      call("certificate_log.list", [], params, options)
    end
  end

  # The +certificates+ operations.
  class Certificates < Resource
    # Get an attestation nonce: +POST /v1/certificates/attestation_nonce+, +params+ in the body.
    def attestation_nonce(params = nil, **options)
      call("certificates.attestation_nonce", [], params, options)
    end

    # Request a certificate: +POST /v1/certificates+, +params+ in the body.
    def create(params = nil, **options)
      call("certificates.create", [], params, options)
    end

    # Download a certificate: +GET /v1/certificates/{certificate_id}/chain+, +params+ in the query.
    def download(certificate_id, params = nil, **options)
      call("certificates.download", [certificate_id], params, options)
    end

    # Get a certificate: +GET /v1/certificates/{certificate_id}+, +params+ in the query.
    def get(certificate_id, params = nil, **options)
      call("certificates.get", [certificate_id], params, options)
    end

    # List certificates: +GET /v1/certificates+, +params+ in the query.
    def list(params = nil, **options)
      call("certificates.list", [], params, options)
    end

    # Renew a certificate: +POST /v1/certificates/{certificate_id}/renew+, +params+ in the body.
    def renew(certificate_id, params = nil, **options)
      call("certificates.renew", [certificate_id], params, options)
    end

    # Revoke a certificate: +POST /v1/certificates/{certificate_id}/revoke+, +params+ in the body.
    def revoke(certificate_id, params = nil, **options)
      call("certificates.revoke", [certificate_id], params, options)
    end
  end

  # The +checkout_sessions+ operations.
  class CheckoutSessions < Resource
    # Start a checkout: +POST /v1/checkout_sessions+, +params+ in the body.
    def create(params = nil, **options)
      call("checkout_sessions.create", [], params, options)
    end
  end

  # The +classifications+ operations.
  class Classifications < Resource
    # Classify a text: +POST /v1/classifications+, +params+ in the body.
    def create(params = nil, **options)
      call("classifications.create", [], params, options)
    end
  end

  # The +compliance+ operations.
  class Compliance < Resource
    # Export the checks: +GET /v1/compliance/export+, +params+ in the query.
    def export(params = nil, **options)
      call("compliance.export", [], params, options)
    end

    # Read the compliance center: +GET /v1/compliance+, +params+ in the query.
    def get(params = nil, **options)
      call("compliance.get", [], params, options)
    end
  end

  # The +compliance_alerts+ operations.
  class ComplianceAlerts < Resource
    # Acknowledge an alert: +POST /v1/compliance/alerts/{compliance_alert_id}/acknowledge+, +params+ in the body.
    def acknowledge(compliance_alert_id, params = nil, **options)
      call("compliance_alerts.acknowledge", [compliance_alert_id], params, options)
    end

    # List compliance alerts: +GET /v1/compliance/alerts+, +params+ in the query.
    def list(params = nil, **options)
      call("compliance_alerts.list", [], params, options)
    end
  end

  # The +compliance_checks+ operations.
  class ComplianceChecks < Resource
    # Get a compliance check: +GET /v1/compliance/checks/{compliance_check_id}+, +params+ in the query.
    def get(compliance_check_id, params = nil, **options)
      call("compliance_checks.get", [compliance_check_id], params, options)
    end

    # List compliance checks: +GET /v1/compliance/checks+, +params+ in the query.
    def list(params = nil, **options)
      call("compliance_checks.list", [], params, options)
    end

    # Run a compliance check: +POST /v1/compliance/checks/{compliance_check_id}/run+, +params+ in the body.
    def run(compliance_check_id, params = nil, **options)
      call("compliance_checks.run", [compliance_check_id], params, options)
    end

    # Change a compliance check: +PATCH /v1/compliance/checks/{compliance_check_id}+, +params+ in the body.
    def update(compliance_check_id, params = nil, **options)
      call("compliance_checks.update", [compliance_check_id], params, options)
    end
  end

  # The +compliance_packs+ operations.
  class CompliancePacks < Resource
    # List compliance packs: +GET /v1/compliance/packs+, +params+ in the query.
    def list(params = nil, **options)
      call("compliance_packs.list", [], params, options)
    end

    # Add or cancel the compliance pack: +PATCH /v1/compliance/packs/{system_id}+, +params+ in the body.
    def update(system_id, params = nil, **options)
      call("compliance_packs.update", [system_id], params, options)
    end
  end

  # The +compliance_tasks+ operations.
  class ComplianceTasks < Resource
    # Close a compliance task: +POST /v1/compliance/tasks/{compliance_task_id}/close+, +params+ in the body.
    def close(compliance_task_id, params = nil, **options)
      call("compliance_tasks.close", [compliance_task_id], params, options)
    end

    # List compliance tasks: +GET /v1/compliance/tasks+, +params+ in the query.
    def list(params = nil, **options)
      call("compliance_tasks.list", [], params, options)
    end

    # Change a compliance task: +PATCH /v1/compliance/tasks/{compliance_task_id}+, +params+ in the body.
    def update(compliance_task_id, params = nil, **options)
      call("compliance_tasks.update", [compliance_task_id], params, options)
    end
  end

  # The +connections+ operations.
  class Connections < Resource
    # Disconnect Slack or Teams: +DELETE /v1/connections/{connection_id}+, +params+ in the query.
    def disconnect(connection_id, params = nil, **options)
      call("connections.disconnect", [connection_id], params, options)
    end

    # List the alert connections: +GET /v1/connections+, +params+ in the query.
    def list(params = nil, **options)
      call("connections.list", [], params, options)
    end
  end

  # The +conversations+ operations.
  class Conversations < Resource
    # Ask the assistant: +POST /v1/assistant/messages+, +params+ in the body.
    def ask(params = nil, **options)
      call("conversations.ask", [], params, options)
    end

    # Delete a conversation: +DELETE /v1/assistant/conversations/{conversation_id}+, +params+ in the query.
    def delete(conversation_id, params = nil, **options)
      call("conversations.delete", [conversation_id], params, options)
    end

    # Read a conversation: +GET /v1/assistant/conversations/{conversation_id}+, +params+ in the query.
    def get(conversation_id, params = nil, **options)
      call("conversations.get", [conversation_id], params, options)
    end

    # List your conversations: +GET /v1/assistant/conversations+, +params+ in the query.
    def list(params = nil, **options)
      call("conversations.list", [], params, options)
    end

    # Keep a conversation: +PUT /v1/assistant/conversations/{conversation_id}+, +params+ in the body.
    def save(conversation_id, params = nil, **options)
      call("conversations.save", [conversation_id], params, options)
    end
  end

  # The +credit+ operations.
  class Credit < Resource
    # Buy credit: +POST /v1/credit+, +params+ in the body.
    def buy(params = nil, **options)
      call("credit.buy", [], params, options)
    end
  end

  # The +detection_membership+ operations.
  class DetectionMembership < Resource
    # Read the detection membership: +GET /v1/detection_membership+, +params+ in the query.
    def get(params = nil, **options)
      call("detection_membership.get", [], params, options)
    end

    # Join shared detection: +POST /v1/detection_membership/join+, +params+ in the body.
    def join(params = nil, **options)
      call("detection_membership.join", [], params, options)
    end

    # Leave shared detection: +POST /v1/detection_membership/leave+, +params+ in the body.
    def leave(params = nil, **options)
      call("detection_membership.leave", [], params, options)
    end

    # Change the detection membership: +PATCH /v1/detection_membership+, +params+ in the body.
    def update(params = nil, **options)
      call("detection_membership.update", [], params, options)
    end
  end

  # The +detection_settings+ operations.
  class DetectionSettings < Resource
    # Read the detection settings: +GET /v1/settings/detection+, +params+ in the query.
    def get(params = nil, **options)
      call("detection_settings.get", [], params, options)
    end
  end

  # The +disclosure_kits+ operations.
  class DisclosureKits < Resource
    # Download the label assets: +GET /v1/systems/{system_id}/disclosure_kit/assets+, +params+ in the query.
    def assets(system_id, params = nil, **options)
      call("disclosure_kits.assets", [system_id], params, options)
    end

    # Read a disclosure kit: +GET /v1/systems/{system}/disclosure_kit+, +params+ in the query.
    def get(system, params = nil, **options)
      call("disclosure_kits.get", [system], params, options)
    end

    # Change a disclosure kit: +PATCH /v1/systems/{system}/disclosure_kit+, +params+ in the body.
    def update(system, params = nil, **options)
      call("disclosure_kits.update", [system], params, options)
    end
  end

  # The +disclosure_labels+ operations.
  class DisclosureLabels < Resource
    # List the disclosure labels: +GET /v1/public/disclosure/labels+, +params+ in the query.
    def list(params = nil, **options)
      call("disclosure_labels.list", [], params, options)
    end
  end

  # The +domains+ operations.
  class Domains < Resource
    # Add a domain: +POST /v1/domains+, +params+ in the body.
    def create(params = nil, **options)
      call("domains.create", [], params, options)
    end

    # Remove a domain: +DELETE /v1/domains/{domain_id}+, +params+ in the query.
    def delete(domain_id, params = nil, **options)
      call("domains.delete", [domain_id], params, options)
    end

    # Get a domain: +GET /v1/domains/{domain_id}+, +params+ in the query.
    def get(domain_id, params = nil, **options)
      call("domains.get", [domain_id], params, options)
    end

    # List domains: +GET /v1/domains+, +params+ in the query.
    def list(params = nil, **options)
      call("domains.list", [], params, options)
    end

    # Validate a domain now: +POST /v1/domains/{domain_id}/validate+, +params+ in the body.
    def validate(domain_id, params = nil, **options)
      call("domains.validate", [domain_id], params, options)
    end
  end

  # The +downloads+ operations.
  class Downloads < Resource
    # List downloads: +GET /v1/downloads+, +params+ in the query.
    def list(params = nil, **options)
      call("downloads.list", [], params, options)
    end
  end

  # The +enrolment_tokens+ operations.
  class EnrolmentTokens < Resource
    # Create an enrolment token: +POST /v1/systems/{system}/enrolment_tokens+, +params+ in the body.
    def create(system, params = nil, **options)
      call("enrolment_tokens.create", [system], params, options)
    end

    # List ACME and EST credentials: +GET /v1/enrolment_tokens+, +params+ in the query.
    def list(params = nil, **options)
      call("enrolment_tokens.list", [], params, options)
    end

    # Revoke an ACME or EST credential: +POST /v1/enrolment_tokens/{enrolment_token_id}/revoke+, +params+ in the body.
    def revoke(enrolment_token_id, params = nil, **options)
      call("enrolment_tokens.revoke", [enrolment_token_id], params, options)
    end
  end

  # The +event_types+ operations.
  class EventTypes < Resource
    # List event types: +GET /v1/event_types+, +params+ in the query.
    def list(params = nil, **options)
      call("event_types.list", [], params, options)
    end
  end

  # The +events+ operations.
  class Events < Resource
    # Read an event: +GET /v1/events/{event_id}+, +params+ in the query.
    def get(event_id, params = nil, **options)
      call("events.get", [event_id], params, options)
    end

    # List events: +GET /v1/events+, +params+ in the query.
    def list(params = nil, **options)
      call("events.list", [], params, options)
    end

    # Follow the live events: +GET /v1/realtime+, +params+ in the query.
    def stream(params = nil, **options)
      call("events.stream", [], params, options)
    end
  end

  # The +evidence_packs+ operations.
  class EvidencePacks < Resource
    # Compare two evidence packs: +GET /v1/evidence_packs/{evidence_pack_id}/compare+, +params+ in the query.
    def compare(evidence_pack_id, params = nil, **options)
      call("evidence_packs.compare", [evidence_pack_id], params, options)
    end

    # Compare two versions: +GET /v1/systems/{system_id}/evidence_packs/compare+, +params+ in the query.
    def compare_versions(system_id, params = nil, **options)
      call("evidence_packs.compare_versions", [system_id], params, options)
    end

    # Download an evidence pack: +GET /v1/evidence_packs/{evidence_pack_id}/download+, +params+ in the query.
    def download(evidence_pack_id, params = nil, **options)
      call("evidence_packs.download", [evidence_pack_id], params, options)
    end

    # Generate an evidence pack: +POST /v1/systems/{system}/evidence_packs/generate+, +params+ in the body.
    def generate(system, params = nil, **options)
      call("evidence_packs.generate", [system], params, options)
    end

    # Get an evidence pack: +GET /v1/evidence_packs/{evidence_pack_id}+, +params+ in the query.
    def get(evidence_pack_id, params = nil, **options)
      call("evidence_packs.get", [evidence_pack_id], params, options)
    end

    # List evidence packs: +GET /v1/evidence_packs+, +params+ in the query.
    def list(params = nil, **options)
      call("evidence_packs.list", [], params, options)
    end

    # List a system's evidence pack versions: +GET /v1/systems/{system}/evidence_packs+, +params+ in the query.
    def list_versions(system, params = nil, **options)
      call("evidence_packs.list_versions", [system], params, options)
    end

    # Share an evidence pack: +POST /v1/evidence_packs/{evidence_pack_id}/share+, +params+ in the body.
    def share(evidence_pack_id, params = nil, **options)
      call("evidence_packs.share", [evidence_pack_id], params, options)
    end
  end

  # The +evidence_record+ operations.
  class EvidenceRecord < Resource
    # Download the basic evidence record: +GET /v1/systems/{system}/evidence_record/download+, +params+ in the query.
    def download(system, params = nil, **options)
      call("evidence_record.download", [system], params, options)
    end

    # Read the basic evidence record: +GET /v1/systems/{system}/evidence_record+, +params+ in the query.
    def get(system, params = nil, **options)
      call("evidence_record.get", [system], params, options)
    end

    # Share the basic evidence record: +POST /v1/systems/{system}/evidence_record/share+, +params+ in the body.
    def share(system, params = nil, **options)
      call("evidence_record.share", [system], params, options)
    end
  end

  # The +evidence_shares+ operations.
  class EvidenceShares < Resource
    # List shares: +GET /v1/evidence_packs/{evidence_pack_id}/shares+, +params+ in the query.
    def list(evidence_pack_id, params = nil, **options)
      call("evidence_shares.list", [evidence_pack_id], params, options)
    end

    # Download a shared evidence export: +GET /v1/public/shares/{token}+, +params+ in the query.
    def open(token, params = nil, **options)
      call("evidence_shares.open", [token], params, options)
    end

    # Revoke a share: +POST /v1/evidence_packs/{evidence_pack_id}/shares/{share_id}/revoke+, +params+ in the body.
    def revoke(evidence_pack_id, share_id, params = nil, **options)
      call("evidence_shares.revoke", [evidence_pack_id, share_id], params, options)
    end

    # Read a shared evidence export: +GET /v1/public/shares/{token}/view+, +params+ in the query.
    def view(token, params = nil, **options)
      call("evidence_shares.view", [token], params, options)
    end
  end

  # The +external_schemes+ operations.
  class ExternalSchemes < Resource
    # List the external schemes: +GET /v1/external_schemes+, +params+ in the query.
    def list(params = nil, **options)
      call("external_schemes.list", [], params, options)
    end

    # List the schemes widar reads: +GET /v1/public/external_schemes+, +params+ in the query.
    def list_public(params = nil, **options)
      call("external_schemes.list_public", [], params, options)
    end
  end

  # The +held_items+ operations.
  class HeldItems < Resource
    # List held work: +GET /v1/billing/held_items+, +params+ in the query.
    def list(params = nil, **options)
      call("held_items.list", [], params, options)
    end
  end

  # The +hosted_manifests+ operations.
  class HostedManifests < Resource
    # Fetch a hosted manifest: +GET /v1/public/manifests/{public_id}+, +params+ in the query.
    def get(public_id, params = nil, **options)
      call("hosted_manifests.get", [public_id], params, options)
    end
  end

  # The +install_manifests+ operations.
  class InstallManifests < Resource
    # Send a sidecar or self-hosted install's finished manifest for recovery: +POST /v1/installs/{install_id}/manifests+, +params+ in the body.
    def create(install_id, params = nil, **options)
      call("install_manifests.create", [install_id], params, options)
    end
  end

  # The +install_signatures+ operations.
  class InstallSignatures < Resource
    # Sign a claim's digest for a sidecar or self-hosted install with its system's certificate: +POST /v1/installs/{install_id}/signatures+, +params+ in the body.
    def create(install_id, params = nil, **options)
      call("install_signatures.create", [install_id], params, options)
    end
  end

  # The +installs+ operations.
  class Installs < Resource
    # Enrol a sidecar or a self-hosted install with an enrolment token: +POST /v1/installs/enrol+, +params+ in the body.
    def enrol(params = nil, **options)
      call("installs.enrol", [], params, options)
    end

    # Get an install: +GET /v1/installs/{install_id}+, +params+ in the query.
    def get(install_id, params = nil, **options)
      call("installs.get", [install_id], params, options)
    end

    # Fetch an install's watermark keys: +GET /v1/installs/{install_id}/keys+, +params+ in the query.
    def keys(install_id, params = nil, **options)
      call("installs.keys", [install_id], params, options)
    end

    # List installs: +GET /v1/installs+, +params+ in the query.
    def list(params = nil, **options)
      call("installs.list", [], params, options)
    end

    # Send an install's output records: +POST /v1/installs/{install_id}/records+, +params+ in the body.
    def records(install_id, params = nil, **options)
      call("installs.records", [install_id], params, options)
    end

    # Register a running install: +POST /v1/installs+, +params+ in the body.
    def register(params = nil, **options)
      call("installs.register", [], params, options)
    end

    # Report an install's usage: +POST /v1/installs/{install_id}/reports+, +params+ in the body.
    def report(install_id, params = nil, **options)
      call("installs.report", [install_id], params, options)
    end
  end

  # The +interop_verifications+ operations.
  class InteropVerifications < Resource
    # Check through the interoperable endpoint: +POST /v1/public/interop/verifications+, +params+ in the body.
    def create(params = nil, **options)
      call("interop_verifications.create", [], params, options)
    end
  end

  # The +invites+ operations.
  class Invites < Resource
    # List the pending invitations: +GET /v1/invites+, +params+ in the query.
    def list(params = nil, **options)
      call("invites.list", [], params, options)
    end
  end

  # The +key_check+ operations.
  class KeyCheck < Resource
    # Check a key: +GET /v1/key_check+, +params+ in the query.
    def get(params = nil, **options)
      call("key_check.get", [], params, options)
    end
  end

  # The +keys+ operations.
  class Keys < Resource
    # Create an API key: +POST /v1/keys+, +params+ in the body.
    def create(params = nil, **options)
      call("keys.create", [], params, options)
    end

    # List API keys: +GET /v1/keys+, +params+ in the query.
    def list(params = nil, **options)
      call("keys.list", [], params, options)
    end

    # Revoke an API key: +DELETE /v1/keys/{key_id}+, +params+ in the query.
    def revoke(key_id, params = nil, **options)
      call("keys.revoke", [key_id], params, options)
    end

    # Roll an API key: +POST /v1/keys/{key_id}/roll+, +params+ in the body.
    def roll(key_id, params = nil, **options)
      call("keys.roll", [key_id], params, options)
    end

    # Change an API key: +PATCH /v1/keys/{key_id}+, +params+ in the body.
    def update(key_id, params = nil, **options)
      call("keys.update", [key_id], params, options)
    end
  end

  # The +legal_entity+ operations.
  class LegalEntity < Resource
    # Read the legal entity: +GET /v1/legal_entity+, +params+ in the query.
    def get(params = nil, **options)
      call("legal_entity.get", [], params, options)
    end

    # Submit the legal entity: +POST /v1/legal_entity/submit+, +params+ in the body.
    def submit(params = nil, **options)
      call("legal_entity.submit", [], params, options)
    end

    # Change the legal entity: +PATCH /v1/legal_entity+, +params+ in the body.
    def update(params = nil, **options)
      call("legal_entity.update", [], params, options)
    end

    # Withdraw the legal entity: +POST /v1/legal_entity/withdraw+, +params+ in the body.
    def withdraw(params = nil, **options)
      call("legal_entity.withdraw", [], params, options)
    end
  end

  # The +legal_entity_messages+ operations.
  class LegalEntityMessages < Resource
    # Reply to staff: +POST /v1/legal_entity/messages+, +params+ in the body.
    def reply(params = nil, **options)
      call("legal_entity_messages.reply", [], params, options)
    end
  end

  # The +licensees+ operations.
  class Licensees < Resource
    # Add a licensee record: +POST /v1/systems/{system_id}/licensees+, +params+ in the body.
    def create(system_id, params = nil, **options)
      call("licensees.create", [system_id], params, options)
    end

    # List licensee records: +GET /v1/systems/{system_id}/licensees+, +params+ in the query.
    def list(system_id, params = nil, **options)
      call("licensees.list", [system_id], params, options)
    end
  end

  # The +manifests+ operations.
  class Manifests < Resource
    # Send a manifest for recovery: +POST /v1/manifests+, +params+ in the body.
    def create(params = nil, **options)
      call("manifests.create", [], params, options)
    end

    # Download a manifest: +GET /v1/manifests/{manifest_id}/c2pa+, +params+ in the query.
    def download(manifest_id, params = nil, **options)
      call("manifests.download", [manifest_id], params, options)
    end

    # Get a manifest: +GET /v1/manifests/{manifest_id}+, +params+ in the query.
    def get(manifest_id, params = nil, **options)
      call("manifests.get", [manifest_id], params, options)
    end
  end

  # The +mark_records+ operations.
  class MarkRecords < Resource
    # Get a mark record: +GET /v1/mark_records/{mark_record_id}+, +params+ in the query.
    def get(mark_record_id, params = nil, **options)
      call("mark_records.get", [mark_record_id], params, options)
    end

    # List mark records: +GET /v1/mark_records+, +params+ in the query.
    def list(params = nil, **options)
      call("mark_records.list", [], params, options)
    end
  end

  # The +marking+ operations.
  class Marking < Resource
    # Export marking volume: +GET /v1/marking/export+, +params+ in the query.
    def export(params = nil, **options)
      call("marking.export", [], params, options)
    end
  end

  # The +marking_batches+ operations.
  class MarkingBatches < Resource
    # Sign many PDFs: +POST /v1/marking_batches+, +params+ in the body.
    def create(params = nil, **options)
      call("marking_batches.create", [], params, options)
    end

    # Download a marking batch: +GET /v1/marking_batches/{marking_batch_id}/download+, +params+ in the query.
    def download(marking_batch_id, params = nil, **options)
      call("marking_batches.download", [marking_batch_id], params, options)
    end

    # Get a marking batch: +GET /v1/marking_batches/{marking_batch_id}+, +params+ in the query.
    def get(marking_batch_id, params = nil, **options)
      call("marking_batches.get", [marking_batch_id], params, options)
    end

    # List batches: +GET /v1/marking_batches+, +params+ in the query.
    def list(params = nil, **options)
      call("marking_batches.list", [], params, options)
    end
  end

  # The +marking_failures+ operations.
  class MarkingFailures < Resource
    # Read a marking failure: +GET /v1/marking_failures/{failure_id}+, +params+ in the query.
    def get(failure_id, params = nil, **options)
      call("marking_failures.get", [failure_id], params, options)
    end

    # List marking failures: +GET /v1/marking_failures+, +params+ in the query.
    def list(params = nil, **options)
      call("marking_failures.list", [], params, options)
    end

    # Resolve a marking failure: +POST /v1/marking_failures/{marking_failure_id}/resolve+, +params+ in the body.
    def resolve(marking_failure_id, params = nil, **options)
      call("marking_failures.resolve", [marking_failure_id], params, options)
    end
  end

  # The +marking_stats+ operations.
  class MarkingStats < Resource
    # Read marking statistics: +GET /v1/marking/stats+, +params+ in the query.
    def get(params = nil, **options)
      call("marking_stats.get", [], params, options)
    end
  end

  # The +markings+ operations.
  class Markings < Resource
    # Mark a file: +POST /v1/markings+, +params+ in the body.
    def create(params = nil, **options)
      call("markings.create", [], params, options)
    end
  end

  # The +mcp_server+ operations.
  class McpServer < Resource
    # Read the MCP server's connection: +GET /v1/mcp_server+, +params+ in the query.
    def get(params = nil, **options)
      call("mcp_server.get", [], params, options)
    end
  end

  # The +member_listing+ operations.
  class MemberListing < Resource
    # Read the member listing: +GET /v1/member_listing+, +params+ in the query.
    def get(params = nil, **options)
      call("member_listing.get", [], params, options)
    end

    # Publish the listing: +POST /v1/member_listing/publish+, +params+ in the body.
    def publish(params = nil, **options)
      call("member_listing.publish", [], params, options)
    end

    # Submit the listing: +POST /v1/member_listing/submit+, +params+ in the body.
    def submit(params = nil, **options)
      call("member_listing.submit", [], params, options)
    end

    # Unpublish the listing: +POST /v1/member_listing/unpublish+, +params+ in the body.
    def unpublish(params = nil, **options)
      call("member_listing.unpublish", [], params, options)
    end

    # Change the member listing: +PATCH /v1/member_listing+, +params+ in the body.
    def update(params = nil, **options)
      call("member_listing.update", [], params, options)
    end

    # Withdraw from review: +POST /v1/member_listing/withdraw+, +params+ in the body.
    def withdraw(params = nil, **options)
      call("member_listing.withdraw", [], params, options)
    end
  end

  # The +member_sign_ins+ operations.
  class MemberSignIns < Resource
    # List how members sign in: +GET /v1/members/sign_ins+, +params+ in the query.
    def list(params = nil, **options)
      call("member_sign_ins.list", [], params, options)
    end
  end

  # The +members+ operations.
  class Members < Resource
    # Get a member listing: +GET /v1/public/members/{slug}+, +params+ in the query.
    def get(slug, params = nil, **options)
      call("members.get", [slug], params, options)
    end

    # List the member directory: +GET /v1/public/members+, +params+ in the query.
    def list(params = nil, **options)
      call("members.list", [], params, options)
    end
  end

  # The +overview+ operations.
  class Overview < Resource
    # Read the overview: +GET /v1/overview+, +params+ in the query.
    def get(params = nil, **options)
      call("overview.get", [], params, options)
    end
  end

  # The +partner_brand+ operations.
  class PartnerBrand < Resource
    # Read your brand and contract: +GET /v1/partner/brand+, +params+ in the query.
    def get(params = nil, **options)
      call("partner_brand.get", [], params, options)
    end

    # Set your brand: +PATCH /v1/partner/brand+, +params+ in the body.
    def update(params = nil, **options)
      call("partner_brand.update", [], params, options)
    end
  end

  # The +partner_revenue_share+ operations.
  class PartnerRevenueShare < Resource
    # Read your revenue share: +GET /v1/partner/revenue_share+, +params+ in the query.
    def get(params = nil, **options)
      call("partner_revenue_share.get", [], params, options)
    end

    # Download a statement: +GET /v1/partner/revenue_share/{period}/statement+, +params+ in the query.
    def statement(period, params = nil, **options)
      call("partner_revenue_share.statement", [period], params, options)
    end
  end

  # The +partner_workspaces+ operations.
  class PartnerWorkspaces < Resource
    # Add an end customer: +POST /v1/partner/workspaces+, +params+ in the body.
    def create(params = nil, **options)
      call("partner_workspaces.create", [], params, options)
    end

    # Read an end customer: +GET /v1/partner/workspaces/{workspace_id}+, +params+ in the query.
    def get(workspace_id, params = nil, **options)
      call("partner_workspaces.get", [workspace_id], params, options)
    end

    # List your end customers: +GET /v1/partner/workspaces+, +params+ in the query.
    def list(params = nil, **options)
      call("partner_workspaces.list", [], params, options)
    end

    # Resume an end customer: +POST /v1/partner/workspaces/{workspace_id}/resume+, +params+ in the body.
    def resume(workspace_id, params = nil, **options)
      call("partner_workspaces.resume", [workspace_id], params, options)
    end

    # Suspend an end customer: +POST /v1/partner/workspaces/{workspace_id}/suspend+, +params+ in the body.
    def suspend(workspace_id, params = nil, **options)
      call("partner_workspaces.suspend", [workspace_id], params, options)
    end
  end

  # The +plan+ operations.
  class Plan < Resource
    # Change the plan: +POST /v1/billing/plan+, +params+ in the body.
    def change(params = nil, **options)
      call("plan.change", [], params, options)
    end

    # Preview a plan change: +GET /v1/billing/plan/preview+, +params+ in the query.
    def preview(params = nil, **options)
      call("plan.preview", [], params, options)
    end
  end

  # The +plans+ operations.
  class Plans < Resource
    # List the plans and prices: +GET /v1/plans+, +params+ in the query.
    def list(params = nil, **options)
      call("plans.list", [], params, options)
    end
  end

  # The +plugin_keys+ operations.
  class PluginKeys < Resource
    # Create a plugin key: +POST /v1/plugin_keys+, +params+ in the body.
    def create(params = nil, **options)
      call("plugin_keys.create", [], params, options)
    end

    # List plugin keys: +GET /v1/plugin_keys+, +params+ in the query.
    def list(params = nil, **options)
      call("plugin_keys.list", [], params, options)
    end

    # Revoke a plugin key: +POST /v1/plugin_keys/{plugin_key_id}/revoke+, +params+ in the body.
    def revoke(plugin_key_id, params = nil, **options)
      call("plugin_keys.revoke", [plugin_key_id], params, options)
    end

    # Roll a plugin key: +POST /v1/plugin_keys/{plugin_key_id}/roll+, +params+ in the body.
    def roll(plugin_key_id, params = nil, **options)
      call("plugin_keys.roll", [plugin_key_id], params, options)
    end
  end

  # The +policies+ operations.
  class Policies < Resource
    # Compare two policy versions: +GET /v1/systems/{system}/policies/compare+, +params+ in the query.
    def compare(system, params = nil, **options)
      call("policies.compare", [system], params, options)
    end

    # Draft a policy: +POST /v1/systems/{system}/policies+, +params+ in the body.
    def create(system, params = nil, **options)
      call("policies.create", [system], params, options)
    end

    # Discard a policy draft: +DELETE /v1/policies/{policy_id}+, +params+ in the query.
    def discard(policy_id, params = nil, **options)
      call("policies.discard", [policy_id], params, options)
    end

    # Get a policy version: +GET /v1/policies/{policie_id}+, +params+ in the query.
    def get(policie_id, params = nil, **options)
      call("policies.get", [policie_id], params, options)
    end

    # List a system's policies: +GET /v1/systems/{system}/policies+, +params+ in the query.
    def list(system, params = nil, **options)
      call("policies.list", [system], params, options)
    end

    # Publish a policy: +POST /v1/policies/{policy_id}/publish+, +params+ in the body.
    def publish(policy_id, params = nil, **options)
      call("policies.publish", [policy_id], params, options)
    end

    # Edit a policy draft: +PATCH /v1/policies/{policy_id}+, +params+ in the body.
    def update(policy_id, params = nil, **options)
      call("policies.update", [policy_id], params, options)
    end
  end

  # The +public_verifications+ operations.
  class PublicVerifications < Resource
    # Check a file: +POST /v1/public/verifications+, +params+ in the body.
    def create(params = nil, **options)
      call("public_verifications.create", [], params, options)
    end

    # Report a wrong result: +POST /v1/public/verifications/{verification_id}/feedback+, +params+ in the body.
    def feedback(verification_id, params = nil, **options)
      call("public_verifications.feedback", [verification_id], params, options)
    end

    # Get a signed result: +GET /v1/public/verifications/{verification_id}/result+, +params+ in the query.
    def result(verification_id, params = nil, **options)
      call("public_verifications.result", [verification_id], params, options)
    end
  end

  # The +public_verify_pages+ operations.
  class PublicVerifyPages < Resource
    # Read a verify page: +GET /v1/public/verify_pages/{slug}+, +params+ in the query.
    def get(slug, params = nil, **options)
      call("public_verify_pages.get", [slug], params, options)
    end
  end

  # The +realtime+ operations.
  class Realtime < Resource
    # Mint a realtime token: +POST /v1/realtime/tokens+, +params+ in the body.
    def create_token(params = nil, **options)
      call("realtime.create_token", [], params, options)
    end
  end

  # The +receipts+ operations.
  class Receipts < Resource
    # Download a receipt: +GET /v1/receipts/{receipt_id}/file+, +params+ in the query.
    def download(receipt_id, params = nil, **options)
      call("receipts.download", [receipt_id], params, options)
    end

    # Get a receipt: +GET /v1/receipts/{receipt_id}+, +params+ in the query.
    def get(receipt_id, params = nil, **options)
      call("receipts.get", [receipt_id], params, options)
    end

    # List receipts: +GET /v1/receipts+, +params+ in the query.
    def list(params = nil, **options)
      call("receipts.list", [], params, options)
    end
  end

  # The +recover+ operations.
  class Recover < Resource
    # List the soft binding algorithms: +GET /c2pa/softbinding/services/supportedAlgorithms+, +params+ in the query.
    def algorithms(params = nil, **options)
      call("recover.algorithms", [], params, options)
    end

    # Recover a credential from a binding: +POST /c2pa/softbinding/matches/byBinding+, +params+ in the body.
    def by_binding(params = nil, **options)
      call("recover.by_binding", [], params, options)
    end

    # Find manifests by a soft binding value: +GET /c2pa/softbinding/matches/byBinding+, +params+ in the query.
    def by_binding_query(params = nil, **options)
      call("recover.by_binding_query", [], params, options)
    end

    # Recover a credential from a file: +POST /c2pa/softbinding/matches/byContent+, +params+ in the body.
    def by_content(params = nil, **options)
      call("recover.by_content", [], params, options)
    end

    # Get a recovered manifest: +GET /c2pa/softbinding/manifests/{manifestId}+, +params+ in the query.
    def manifest(manifestId, params = nil, **options)
      call("recover.manifest", [manifestId], params, options)
    end
  end

  # The +renewal_agents+ operations.
  class RenewalAgents < Resource
    # List renewal daemons: +GET /v1/renewal_agents+, +params+ in the query.
    def list(params = nil, **options)
      call("renewal_agents.list", [], params, options)
    end
  end

  # The +route_reports+ operations.
  class RouteReports < Resource
    # Report a route's day: +POST /v1/routes/{route_id}/reports+, +params+ in the body.
    def create(route_id, params = nil, **options)
      call("route_reports.create", [route_id], params, options)
    end
  end

  # The +routes+ operations.
  class Routes < Resource
    # Read a capability record: +GET /v1/public/routes/{workspace}+, +params+ in the query.
    def capability_record(workspace, params = nil, **options)
      call("routes.capability_record", [workspace], params, options)
    end

    # Add a route: +POST /v1/routes+, +params+ in the body.
    def create(params = nil, **options)
      call("routes.create", [], params, options)
    end

    # Remove a route: +DELETE /v1/routes/{route_id}+, +params+ in the query.
    def delete(route_id, params = nil, **options)
      call("routes.delete", [route_id], params, options)
    end

    # Find eligible routes: +GET /v1/routes/eligible+, +params+ in the query.
    def eligible(params = nil, **options)
      call("routes.eligible", [], params, options)
    end

    # Export routes: +GET /v1/routes/export+, +params+ in the query.
    def export(params = nil, **options)
      call("routes.export", [], params, options)
    end

    # Get a route: +GET /v1/routes/{route_id}+, +params+ in the query.
    def get(route_id, params = nil, **options)
      call("routes.get", [route_id], params, options)
    end

    # Import routes: +POST /v1/routes/import+, +params+ in the body.
    def import(params = nil, **options)
      call("routes.import", [], params, options)
    end

    # List routes: +GET /v1/routes+, +params+ in the query.
    def list(params = nil, **options)
      call("routes.list", [], params, options)
    end

    # Change a route: +PATCH /v1/routes/{route_id}+, +params+ in the body.
    def update(route_id, params = nil, **options)
      call("routes.update", [route_id], params, options)
    end

    # Verify a route: +POST /v1/routes/{route_id}/verify+, +params+ in the body.
    def verify(route_id, params = nil, **options)
      call("routes.verify", [route_id], params, options)
    end
  end

  # The +sales_meetings+ operations.
  class SalesMeetings < Resource
    # List meetings with sales: +GET /v1/sales_meetings+, +params+ in the query.
    def list(params = nil, **options)
      call("sales_meetings.list", [], params, options)
    end

    # List times to meet sales: +GET /v1/sales_meetings/slots+, +params+ in the query.
    def slots(params = nil, **options)
      call("sales_meetings.slots", [], params, options)
    end
  end

  # The +search+ operations.
  class Search < Resource
    # Search the workspace: +GET /v1/search+, +params+ in the query.
    def query(params = nil, **options)
      call("search.query", [], params, options)
    end
  end

  # The +settings_certificates+ operations.
  class SettingsCertificates < Resource
    # Read the certificate settings: +GET /v1/settings/certificates+, +params+ in the query.
    def get(params = nil, **options)
      call("settings_certificates.get", [], params, options)
    end

    # Change the certificate settings: +PATCH /v1/settings/certificates+, +params+ in the body.
    def update(params = nil, **options)
      call("settings_certificates.update", [], params, options)
    end
  end

  # The +settings_classify+ operations.
  class SettingsClassify < Resource
    # Read the classifier defaults: +GET /v1/settings/classify+, +params+ in the query.
    def get(params = nil, **options)
      call("settings_classify.get", [], params, options)
    end

    # Change the classifier defaults: +PATCH /v1/settings/classify+, +params+ in the body.
    def update(params = nil, **options)
      call("settings_classify.update", [], params, options)
    end
  end

  # The +settings_data+ operations.
  class SettingsData < Resource
    # Read the data settings: +GET /v1/settings/data+, +params+ in the query.
    def get(params = nil, **options)
      call("settings_data.get", [], params, options)
    end
  end

  # The +settings_disclose+ operations.
  class SettingsDisclose < Resource
    # Read the disclosure defaults: +GET /v1/settings/disclose+, +params+ in the query.
    def get(params = nil, **options)
      call("settings_disclose.get", [], params, options)
    end

    # Change the disclosure defaults: +PATCH /v1/settings/disclose+, +params+ in the body.
    def update(params = nil, **options)
      call("settings_disclose.update", [], params, options)
    end
  end

  # The +settings_documents+ operations.
  class SettingsDocuments < Resource
    # Read the document signing settings: +GET /v1/settings/documents+, +params+ in the query.
    def get(params = nil, **options)
      call("settings_documents.get", [], params, options)
    end

    # Change the document signing settings: +PATCH /v1/settings/documents+, +params+ in the body.
    def update(params = nil, **options)
      call("settings_documents.update", [], params, options)
    end
  end

  # The +settings_general+ operations.
  class SettingsGeneral < Resource
    # Read the general settings: +GET /v1/settings/general+, +params+ in the query.
    def get(params = nil, **options)
      call("settings_general.get", [], params, options)
    end
  end

  # The +settings_marking+ operations.
  class SettingsMarking < Resource
    # Read the marking defaults: +GET /v1/settings/marking+, +params+ in the query.
    def get(params = nil, **options)
      call("settings_marking.get", [], params, options)
    end

    # Change the marking defaults: +PATCH /v1/settings/marking+, +params+ in the body.
    def update(params = nil, **options)
      call("settings_marking.update", [], params, options)
    end
  end

  # The +settings_notifications+ operations.
  class SettingsNotifications < Resource
    # Read the notice defaults: +GET /v1/settings/notifications+, +params+ in the query.
    def get(params = nil, **options)
      call("settings_notifications.get", [], params, options)
    end

    # Change a notice default: +PATCH /v1/settings/notifications+, +params+ in the body.
    def update(params = nil, **options)
      call("settings_notifications.update", [], params, options)
    end
  end

  # The +settings_security+ operations.
  class SettingsSecurity < Resource
    # Read the sign-in settings: +GET /v1/settings/security+, +params+ in the query.
    def get(params = nil, **options)
      call("settings_security.get", [], params, options)
    end

    # Test single sign-on: +POST /v1/settings/security/test+, +params+ in the body.
    def test(params = nil, **options)
      call("settings_security.test", [], params, options)
    end

    # Change the sign-in settings: +PATCH /v1/settings/security+, +params+ in the body.
    def update(params = nil, **options)
      call("settings_security.update", [], params, options)
    end
  end

  # The +settings_uses+ operations.
  class SettingsUses < Resource
    # Read the workspace's uses: +GET /v1/settings/uses+, +params+ in the query.
    def get(params = nil, **options)
      call("settings_uses.get", [], params, options)
    end

    # Change the workspace's uses: +PATCH /v1/settings/uses+, +params+ in the body.
    def update(params = nil, **options)
      call("settings_uses.update", [], params, options)
    end
  end

  # The +settings_verify_pages+ operations.
  class SettingsVerifyPages < Resource
    # Read the verify page defaults: +GET /v1/settings/verify_pages+, +params+ in the query.
    def get(params = nil, **options)
      call("settings_verify_pages.get", [], params, options)
    end

    # Change the verify page defaults: +PATCH /v1/settings/verify_pages+, +params+ in the body.
    def update(params = nil, **options)
      call("settings_verify_pages.update", [], params, options)
    end
  end

  # The +setup+ operations.
  class Setup < Resource
    # Answer a setup step: +PATCH /v1/setup+, +params+ in the body.
    def update(params = nil, **options)
      call("setup.update", [], params, options)
    end
  end

  # The +setup_steps+ operations.
  class SetupSteps < Resource
    # Dismiss a setup step: +POST /v1/overview/setup/{step}/dismiss+, +params+ in the body.
    def dismiss(step, params = nil, **options)
      call("setup_steps.dismiss", [step], params, options)
    end

    # Bring back a setup step: +POST /v1/overview/setup/{step}/restore+, +params+ in the body.
    def restore(step, params = nil, **options)
      call("setup_steps.restore", [step], params, options)
    end
  end

  # The +shared_results+ operations.
  class SharedResults < Resource
    # Read a shared result: +GET /v1/public/shared_results/{slug}+, +params+ in the query.
    def get(slug, params = nil, **options)
      call("shared_results.get", [slug], params, options)
    end
  end

  # The +signatures+ operations.
  class Signatures < Resource
    # Sign a digest: +POST /v1/signatures+, +params+ in the body.
    def create(params = nil, **options)
      call("signatures.create", [], params, options)
    end
  end

  # The +signed_documents+ operations.
  class SignedDocuments < Resource
    # Read a signed document: +GET /v1/signed_documents/{signed_document_id}+, +params+ in the query.
    def get(signed_document_id, params = nil, **options)
      call("signed_documents.get", [signed_document_id], params, options)
    end
  end

  # The +signing_log+ operations.
  class SigningLog < Resource
    # Export the signing log: +GET /v1/signing_log/export+, +params+ in the query.
    def export(params = nil, **options)
      call("signing_log.export", [], params, options)
    end

    # Read the signing log: +GET /v1/signing_log+, +params+ in the query.
    def list(params = nil, **options)
      call("signing_log.list", [], params, options)
    end
  end

  # The +signups+ operations.
  class Signups < Resource
    # Sign up: +POST /v1/signups+, +params+ in the body.
    def create(params = nil, **options)
      call("signups.create", [], params, options)
    end

    # Verify a sign-up: +POST /v1/signups/{signup_id}/verify+, +params+ in the body.
    def verify(signup_id, params = nil, **options)
      call("signups.verify", [signup_id], params, options)
    end
  end

  # The +sso+ operations.
  class Sso < Resource
    # Find how an email signs in: +GET /v1/sso/discover+, +params+ in the query.
    def discover(params = nil, **options)
      call("sso.discover", [], params, options)
    end

    # Sign in with single sign-on: +POST /v1/sso/start+, +params+ in the body.
    def start(params = nil, **options)
      call("sso.start", [], params, options)
    end
  end

  # The +sso_sign_ins+ operations.
  class SsoSignIns < Resource
    # List single sign-on attempts: +GET /v1/settings/security/sign_ins+, +params+ in the query.
    def list(params = nil, **options)
      call("sso_sign_ins.list", [], params, options)
    end
  end

  # The +support_tickets+ operations.
  class SupportTickets < Resource
    # Open a support ticket: +POST /v1/support/tickets+, +params+ in the body.
    def create(params = nil, **options)
      call("support_tickets.create", [], params, options)
    end

    # List your support tickets: +GET /v1/support/tickets+, +params+ in the query.
    def list(params = nil, **options)
      call("support_tickets.list", [], params, options)
    end
  end

  # The +systems+ operations.
  class Systems < Resource
    # Create a system: +POST /v1/systems+, +params+ in the body.
    def create(params = nil, **options)
      call("systems.create", [], params, options)
    end

    # Get a system: +GET /v1/systems/{system_id}+, +params+ in the query.
    def get(system_id, params = nil, **options)
      call("systems.get", [system_id], params, options)
    end

    # List systems: +GET /v1/systems+, +params+ in the query.
    def list(params = nil, **options)
      call("systems.list", [], params, options)
    end

    # Retire a system: +POST /v1/systems/{system_id}/retire+, +params+ in the body.
    def retire(system_id, params = nil, **options)
      call("systems.retire", [system_id], params, options)
    end

    # Submit a system for validation: +POST /v1/systems/{system_id}/submit_validation+, +params+ in the body.
    def submit_validation(system_id, params = nil, **options)
      call("systems.submit_validation", [system_id], params, options)
    end

    # Change a system: +PATCH /v1/systems/{system_id}+, +params+ in the body.
    def update(system_id, params = nil, **options)
      call("systems.update", [system_id], params, options)
    end
  end

  # The +test_runs+ operations.
  class TestRuns < Resource
    # Start a test run: +POST /v1/systems/{system}/test_runs+, +params+ in the body.
    def create(system, params = nil, **options)
      call("test_runs.create", [system], params, options)
    end

    # Get a test run: +GET /v1/test_runs/{test_run_id}+, +params+ in the query.
    def get(test_run_id, params = nil, **options)
      call("test_runs.get", [test_run_id], params, options)
    end

    # List test runs: +GET /v1/systems/{system}/test_runs+, +params+ in the query.
    def list(system, params = nil, **options)
      call("test_runs.list", [system], params, options)
    end
  end

  # The +test_triggers+ operations.
  class TestTriggers < Resource
    # Trigger a sample event: +POST /v1/test_triggers+, +params+ in the body.
    def create(params = nil, **options)
      call("test_triggers.create", [], params, options)
    end
  end

  # The +timestamp_authority+ operations.
  class TimestampAuthority < Resource
    # Read the timestamp endpoint: +GET /v1/timestamp_authority+, +params+ in the query.
    def get(params = nil, **options)
      call("timestamp_authority.get", [], params, options)
    end
  end

  # The +timestamps+ operations.
  class Timestamps < Resource
    # Timestamp a hash: a classical token, a post-quantum one, or both: +POST /v1/timestamps+, +params+ in the body.
    def create(params = nil, **options)
      call("timestamps.create", [], params, options)
    end

    # Get a timestamp: +GET /v1/timestamps/{timestamp_id}+, +params+ in the query.
    def get(timestamp_id, params = nil, **options)
      call("timestamps.get", [timestamp_id], params, options)
    end

    # List timestamps: +GET /v1/timestamps+, +params+ in the query.
    def list(params = nil, **options)
      call("timestamps.list", [], params, options)
    end

    # Download a timestamp token: +GET /v1/timestamps/{timestamp_id}/token+, +params+ in the query.
    def token(timestamp_id, params = nil, **options)
      call("timestamps.token", [timestamp_id], params, options)
    end

    # Verify a timestamp token against widar's roots: +POST /v1/timestamps/verify+, +params+ in the body.
    def verify(params = nil, **options)
      call("timestamps.verify", [], params, options)
    end
  end

  # The +trust_page+ operations.
  class TrustPage < Resource
    # Read the trust page: +GET /v1/trust_page+, +params+ in the query.
    def get(params = nil, **options)
      call("trust_page.get", [], params, options)
    end

    # Publish the trust page: +POST /v1/trust_page/publish+, +params+ in the body.
    def publish(params = nil, **options)
      call("trust_page.publish", [], params, options)
    end

    # Unpublish the trust page: +POST /v1/trust_page/unpublish+, +params+ in the body.
    def unpublish(params = nil, **options)
      call("trust_page.unpublish", [], params, options)
    end

    # Change the trust page: +PATCH /v1/trust_page+, +params+ in the body.
    def update(params = nil, **options)
      call("trust_page.update", [], params, options)
    end
  end

  # The +trust_pages+ operations.
  class TrustPages < Resource
    # Read a trust page: +GET /v1/public/trust_pages/{slug}+, +params+ in the query.
    def get(slug, params = nil, **options)
      call("trust_pages.get", [slug], params, options)
    end
  end

  # The +tsa_certificates+ operations.
  class TsaCertificates < Resource
    # List the TSA certificates: +GET /v1/tsa_certificates+, +params+ in the query.
    def list(params = nil, **options)
      call("tsa_certificates.list", [], params, options)
    end
  end

  # The +tsa_credentials+ operations.
  class TsaCredentials < Resource
    # Create a TSA credential: +POST /v1/tsa_credentials+, +params+ in the body.
    def create(params = nil, **options)
      call("tsa_credentials.create", [], params, options)
    end

    # List TSA credentials: +GET /v1/tsa_credentials+, +params+ in the query.
    def list(params = nil, **options)
      call("tsa_credentials.list", [], params, options)
    end

    # Revoke a TSA credential: +POST /v1/tsa_credentials/{tsa_credential_id}/revoke+, +params+ in the body.
    def revoke(tsa_credential_id, params = nil, **options)
      call("tsa_credentials.revoke", [tsa_credential_id], params, options)
    end
  end

  # The +upgrade_requests+ operations.
  class UpgradeRequests < Resource
    # List upgrade requests: +GET /v1/upgrade_requests+, +params+ in the query.
    def list(params = nil, **options)
      call("upgrade_requests.list", [], params, options)
    end
  end

  # The +uploads+ operations.
  class Uploads < Resource
    # Upload files: +POST /v1/uploads+, +params+ in the body.
    def create(params = nil, **options)
      call("uploads.create", [], params, options)
    end

    # Read an upload: +GET /v1/uploads/{upload_id}+, +params+ in the query.
    def get(upload_id, params = nil, **options)
      call("uploads.get", [upload_id], params, options)
    end
  end

  # The +usage+ operations.
  class Usage < Resource
    # Read usage: +GET /v1/usage+, +params+ in the query.
    def get(params = nil, **options)
      call("usage.get", [], params, options)
    end
  end

  # The +verifications+ operations.
  class Verifications < Resource
    # Verify a file: +POST /v1/verifications+, +params+ in the body.
    def create(params = nil, **options)
      call("verifications.create", [], params, options)
    end

    # Export verifications: +GET /v1/verifications/export+, +params+ in the query.
    def export(params = nil, **options)
      call("verifications.export", [], params, options)
    end

    # Get a verification: +GET /v1/verifications/{verification_id}+, +params+ in the query.
    def get(verification_id, params = nil, **options)
      call("verifications.get", [verification_id], params, options)
    end

    # List verifications: +GET /v1/verifications+, +params+ in the query.
    def list(params = nil, **options)
      call("verifications.list", [], params, options)
    end

    # Get the signed result: +GET /v1/verifications/{verification_id}/result+, +params+ in the query.
    def result(verification_id, params = nil, **options)
      call("verifications.result", [verification_id], params, options)
    end

    # Share a result: +POST /v1/verifications/{verification_id}/share+, +params+ in the body.
    def share(verification_id, params = nil, **options)
      call("verifications.share", [verification_id], params, options)
    end

    # Stop sharing a verification's result: +DELETE /v1/verifications/{verification_id}/share+, +params+ in the query.
    def unshare(verification_id, params = nil, **options)
      call("verifications.unshare", [verification_id], params, options)
    end

    # Change a verification's notes: +PATCH /v1/verifications/{verification_id}+, +params+ in the body.
    def update(verification_id, params = nil, **options)
      call("verifications.update", [verification_id], params, options)
    end
  end

  # The +verify_page_feedback+ operations.
  class VerifyPageFeedback < Resource
    # List reports of a wrong result: +GET /v1/verify_pages/{verify_page_id}/feedback+, +params+ in the query.
    def list(verify_page_id, params = nil, **options)
      call("verify_page_feedback.list", [verify_page_id], params, options)
    end

    # Mark a report reviewed: +POST /v1/verify_pages/{verify_page_id}/feedback/{feedback_id}/review+, +params+ in the body.
    def review(verify_page_id, feedback_id, params = nil, **options)
      call("verify_page_feedback.review", [verify_page_id, feedback_id], params, options)
    end
  end

  # The +verify_pages+ operations.
  class VerifyPages < Resource
    # Check against a verify page: +POST /v1/public/verify_pages/{slug}/verifications+, +params+ in the body.
    def check(slug, params = nil, **options)
      call("verify_pages.check", [slug], params, options)
    end

    # Create a system's verify page: +POST /v1/verify_pages+, +params+ in the body.
    def create(params = nil, **options)
      call("verify_pages.create", [], params, options)
    end

    # Get a verify page: +GET /v1/verify_pages/{verify_page_id}+, +params+ in the query.
    def get(verify_page_id, params = nil, **options)
      call("verify_pages.get", [verify_page_id], params, options)
    end

    # List verify pages: +GET /v1/verify_pages+, +params+ in the query.
    def list(params = nil, **options)
      call("verify_pages.list", [], params, options)
    end

    # Publish a verify page: +POST /v1/verify_pages/{verify_page_id}/publish+, +params+ in the body.
    def publish(verify_page_id, params = nil, **options)
      call("verify_pages.publish", [verify_page_id], params, options)
    end

    # Unpublish a verify page: +POST /v1/verify_pages/{verify_page_id}/unpublish+, +params+ in the body.
    def unpublish(verify_page_id, params = nil, **options)
      call("verify_pages.unpublish", [verify_page_id], params, options)
    end

    # Change a verify page: +PATCH /v1/verify_pages/{verify_page_id}+, +params+ in the body.
    def update(verify_page_id, params = nil, **options)
      call("verify_pages.update", [verify_page_id], params, options)
    end
  end

  # The +watermark_keys+ operations.
  class WatermarkKeys < Resource
    # Get a watermark key: +GET /v1/watermark_keys/{watermark_key_id}+, +params+ in the query.
    def get(watermark_key_id, params = nil, **options)
      call("watermark_keys.get", [watermark_key_id], params, options)
    end

    # Import a key for attribution: +POST /v1/watermark_keys/import+, +params+ in the body.
    def import(params = nil, **options)
      call("watermark_keys.import", [], params, options)
    end

    # Move a registered key to attribution: +POST /v1/watermark_keys/{watermark_key_id}/import+, +params+ in the body.
    def import_registered(watermark_key_id, params = nil, **options)
      call("watermark_keys.import_registered", [watermark_key_id], params, options)
    end

    # List a system's watermark keys: +GET /v1/systems/{system}/watermark_keys+, +params+ in the query.
    def list(system, params = nil, **options)
      call("watermark_keys.list", [system], params, options)
    end

    # List registered and imported keys: +GET /v1/watermark_keys+, +params+ in the query.
    def list_imported(params = nil, **options)
      call("watermark_keys.list_imported", [], params, options)
    end

    # Register a key for detection: +POST /v1/watermark_keys/register+, +params+ in the body.
    def register(params = nil, **options)
      call("watermark_keys.register", [], params, options)
    end

    # Reply to staff: +POST /v1/watermark_keys/{watermark_key_id}/messages+, +params+ in the body.
    def reply(watermark_key_id, params = nil, **options)
      call("watermark_keys.reply", [watermark_key_id], params, options)
    end

    # Rotate a watermark key: +POST /v1/watermark_keys/{watermark_key_id}/rotate+, +params+ in the body.
    def rotate(watermark_key_id, params = nil, **options)
      call("watermark_keys.rotate", [watermark_key_id], params, options)
    end

    # Send the wrapped key: +POST /v1/watermark_keys/{watermark_key_id}/material+, +params+ in the body.
    def send_material(watermark_key_id, params = nil, **options)
      call("watermark_keys.send_material", [watermark_key_id], params, options)
    end

    # Withdraw a key: +POST /v1/watermark_keys/{watermark_key_id}/withdraw+, +params+ in the body.
    def withdraw(watermark_key_id, params = nil, **options)
      call("watermark_keys.withdraw", [watermark_key_id], params, options)
    end
  end

  # The +webhook_deliveries+ operations.
  class WebhookDeliveries < Resource
    # Get a webhook delivery: +GET /v1/webhook_deliveries/{delivery_id}+, +params+ in the query.
    def get(delivery_id, params = nil, **options)
      call("webhook_deliveries.get", [delivery_id], params, options)
    end

    # List webhook deliveries: +GET /v1/webhook_deliveries+, +params+ in the query.
    def list(params = nil, **options)
      call("webhook_deliveries.list", [], params, options)
    end

    # Resend a delivery: +POST /v1/webhook_deliveries/{delivery_id}/resend+, +params+ in the body.
    def resend(delivery_id, params = nil, **options)
      call("webhook_deliveries.resend", [delivery_id], params, options)
    end
  end

  # The +webhook_inbox+ operations.
  class WebhookInbox < Resource
    # Clear the webhook inbox: +DELETE /v1/webhook_inbox/requests+, +params+ in the query.
    def clear(params = nil, **options)
      call("webhook_inbox.clear", [], params, options)
    end

    # Read the webhook inbox: +GET /v1/webhook_inbox+, +params+ in the query.
    def get(params = nil, **options)
      call("webhook_inbox.get", [], params, options)
    end
  end

  # The +webhooks+ operations.
  class Webhooks < Resource
    # Create a webhook endpoint: +POST /v1/webhook_endpoints+, +params+ in the body.
    def create(params = nil, **options)
      call("webhooks.create", [], params, options)
    end

    # Delete a webhook endpoint: +DELETE /v1/webhook_endpoints/{endpoint_id}+, +params+ in the query.
    def delete(endpoint_id, params = nil, **options)
      call("webhooks.delete", [endpoint_id], params, options)
    end

    # Get a webhook endpoint: +GET /v1/webhook_endpoints/{endpoint_id}+, +params+ in the query.
    def get(endpoint_id, params = nil, **options)
      call("webhooks.get", [endpoint_id], params, options)
    end

    # Read webhook health: +GET /v1/webhook_endpoints/health+, +params+ in the query.
    def health(params = nil, **options)
      call("webhooks.health", [], params, options)
    end

    # List webhook endpoints: +GET /v1/webhook_endpoints+, +params+ in the query.
    def list(params = nil, **options)
      call("webhooks.list", [], params, options)
    end

    # Read the webhook public key: +GET /v1/webhooks/public_key+, +params+ in the query.
    def public_key(params = nil, **options)
      call("webhooks.public_key", [], params, options)
    end

    # Resend missed deliveries: +POST /v1/webhook_endpoints/{endpoint_id}/recover+, +params+ in the body.
    def recover(endpoint_id, params = nil, **options)
      call("webhooks.recover", [endpoint_id], params, options)
    end

    # Roll a webhook secret: +POST /v1/webhook_endpoints/{endpoint_id}/roll_secret+, +params+ in the body.
    def roll_secret(endpoint_id, params = nil, **options)
      call("webhooks.roll_secret", [endpoint_id], params, options)
    end

    # Send a test event: +POST /v1/webhook_endpoints/{endpoint_id}/test+, +params+ in the body.
    def test(endpoint_id, params = nil, **options)
      call("webhooks.test", [endpoint_id], params, options)
    end

    # Change a webhook endpoint: +PATCH /v1/webhook_endpoints/{endpoint_id}+, +params+ in the body.
    def update(endpoint_id, params = nil, **options)
      call("webhooks.update", [endpoint_id], params, options)
    end
  end

  # The +workspace+ operations.
  class Workspace < Resource
    # Read the workspace: +GET /v1/workspace+, +params+ in the query.
    def get(params = nil, **options)
      call("workspace.get", [], params, options)
    end
  end

  # The +workspace_members+ operations.
  class WorkspaceMembers < Resource
    # List the members: +GET /v1/members+, +params+ in the query.
    def list(params = nil, **options)
      call("workspace_members.list", [], params, options)
    end
  end

  # Every resource, one reader each.
  module Resources
    attr_reader :access_requests, :accreditations, :addons, :agent_payments, :agent_prompts, :alert_rules, :api_logs, :assistant_actions, :attestation_measurements, :attestations, :badge, :billing, :billing_activity, :certificate_log, :certificates, :checkout_sessions, :classifications, :compliance, :compliance_alerts, :compliance_checks, :compliance_packs, :compliance_tasks, :connections, :conversations, :credit, :detection_membership, :detection_settings, :disclosure_kits, :disclosure_labels, :domains, :downloads, :enrolment_tokens, :event_types, :events, :evidence_packs, :evidence_record, :evidence_shares, :external_schemes, :held_items, :hosted_manifests, :install_manifests, :install_signatures, :installs, :interop_verifications, :invites, :key_check, :keys, :legal_entity, :legal_entity_messages, :licensees, :manifests, :mark_records, :marking, :marking_batches, :marking_failures, :marking_stats, :markings, :mcp_server, :member_listing, :member_sign_ins, :members, :overview, :partner_brand, :partner_revenue_share, :partner_workspaces, :plan, :plans, :plugin_keys, :policies, :public_verifications, :public_verify_pages, :realtime, :receipts, :recover, :renewal_agents, :route_reports, :routes, :sales_meetings, :search, :settings_certificates, :settings_classify, :settings_data, :settings_disclose, :settings_documents, :settings_general, :settings_marking, :settings_notifications, :settings_security, :settings_uses, :settings_verify_pages, :setup, :setup_steps, :shared_results, :signatures, :signed_documents, :signing_log, :signups, :sso, :sso_sign_ins, :support_tickets, :systems, :test_runs, :test_triggers, :timestamp_authority, :timestamps, :trust_page, :trust_pages, :tsa_certificates, :tsa_credentials, :upgrade_requests, :uploads, :usage, :verifications, :verify_page_feedback, :verify_pages, :watermark_keys, :webhook_deliveries, :webhook_inbox, :webhooks, :workspace, :workspace_members

    private

    def attach_resources
      @access_requests = AccessRequests.new(self)
      @accreditations = Accreditations.new(self)
      @addons = Addons.new(self)
      @agent_payments = AgentPayments.new(self)
      @agent_prompts = AgentPrompts.new(self)
      @alert_rules = AlertRules.new(self)
      @api_logs = ApiLogs.new(self)
      @assistant_actions = AssistantActions.new(self)
      @attestation_measurements = AttestationMeasurements.new(self)
      @attestations = Attestations.new(self)
      @badge = Badge.new(self)
      @billing = Billing.new(self)
      @billing_activity = BillingActivity.new(self)
      @certificate_log = CertificateLog.new(self)
      @certificates = Certificates.new(self)
      @checkout_sessions = CheckoutSessions.new(self)
      @classifications = Classifications.new(self)
      @compliance = Compliance.new(self)
      @compliance_alerts = ComplianceAlerts.new(self)
      @compliance_checks = ComplianceChecks.new(self)
      @compliance_packs = CompliancePacks.new(self)
      @compliance_tasks = ComplianceTasks.new(self)
      @connections = Connections.new(self)
      @conversations = Conversations.new(self)
      @credit = Credit.new(self)
      @detection_membership = DetectionMembership.new(self)
      @detection_settings = DetectionSettings.new(self)
      @disclosure_kits = DisclosureKits.new(self)
      @disclosure_labels = DisclosureLabels.new(self)
      @domains = Domains.new(self)
      @downloads = Downloads.new(self)
      @enrolment_tokens = EnrolmentTokens.new(self)
      @event_types = EventTypes.new(self)
      @events = Events.new(self)
      @evidence_packs = EvidencePacks.new(self)
      @evidence_record = EvidenceRecord.new(self)
      @evidence_shares = EvidenceShares.new(self)
      @external_schemes = ExternalSchemes.new(self)
      @held_items = HeldItems.new(self)
      @hosted_manifests = HostedManifests.new(self)
      @install_manifests = InstallManifests.new(self)
      @install_signatures = InstallSignatures.new(self)
      @installs = Installs.new(self)
      @interop_verifications = InteropVerifications.new(self)
      @invites = Invites.new(self)
      @key_check = KeyCheck.new(self)
      @keys = Keys.new(self)
      @legal_entity = LegalEntity.new(self)
      @legal_entity_messages = LegalEntityMessages.new(self)
      @licensees = Licensees.new(self)
      @manifests = Manifests.new(self)
      @mark_records = MarkRecords.new(self)
      @marking = Marking.new(self)
      @marking_batches = MarkingBatches.new(self)
      @marking_failures = MarkingFailures.new(self)
      @marking_stats = MarkingStats.new(self)
      @markings = Markings.new(self)
      @mcp_server = McpServer.new(self)
      @member_listing = MemberListing.new(self)
      @member_sign_ins = MemberSignIns.new(self)
      @members = Members.new(self)
      @overview = Overview.new(self)
      @partner_brand = PartnerBrand.new(self)
      @partner_revenue_share = PartnerRevenueShare.new(self)
      @partner_workspaces = PartnerWorkspaces.new(self)
      @plan = Plan.new(self)
      @plans = Plans.new(self)
      @plugin_keys = PluginKeys.new(self)
      @policies = Policies.new(self)
      @public_verifications = PublicVerifications.new(self)
      @public_verify_pages = PublicVerifyPages.new(self)
      @realtime = Realtime.new(self)
      @receipts = Receipts.new(self)
      @recover = Recover.new(self)
      @renewal_agents = RenewalAgents.new(self)
      @route_reports = RouteReports.new(self)
      @routes = Routes.new(self)
      @sales_meetings = SalesMeetings.new(self)
      @search = Search.new(self)
      @settings_certificates = SettingsCertificates.new(self)
      @settings_classify = SettingsClassify.new(self)
      @settings_data = SettingsData.new(self)
      @settings_disclose = SettingsDisclose.new(self)
      @settings_documents = SettingsDocuments.new(self)
      @settings_general = SettingsGeneral.new(self)
      @settings_marking = SettingsMarking.new(self)
      @settings_notifications = SettingsNotifications.new(self)
      @settings_security = SettingsSecurity.new(self)
      @settings_uses = SettingsUses.new(self)
      @settings_verify_pages = SettingsVerifyPages.new(self)
      @setup = Setup.new(self)
      @setup_steps = SetupSteps.new(self)
      @shared_results = SharedResults.new(self)
      @signatures = Signatures.new(self)
      @signed_documents = SignedDocuments.new(self)
      @signing_log = SigningLog.new(self)
      @signups = Signups.new(self)
      @sso = Sso.new(self)
      @sso_sign_ins = SsoSignIns.new(self)
      @support_tickets = SupportTickets.new(self)
      @systems = Systems.new(self)
      @test_runs = TestRuns.new(self)
      @test_triggers = TestTriggers.new(self)
      @timestamp_authority = TimestampAuthority.new(self)
      @timestamps = Timestamps.new(self)
      @trust_page = TrustPage.new(self)
      @trust_pages = TrustPages.new(self)
      @tsa_certificates = TsaCertificates.new(self)
      @tsa_credentials = TsaCredentials.new(self)
      @upgrade_requests = UpgradeRequests.new(self)
      @uploads = Uploads.new(self)
      @usage = Usage.new(self)
      @verifications = Verifications.new(self)
      @verify_page_feedback = VerifyPageFeedback.new(self)
      @verify_pages = VerifyPages.new(self)
      @watermark_keys = WatermarkKeys.new(self)
      @webhook_deliveries = WebhookDeliveries.new(self)
      @webhook_inbox = WebhookInbox.new(self)
      @webhooks = Webhooks.new(self)
      @workspace = Workspace.new(self)
      @workspace_members = WorkspaceMembers.new(self)
    end
  end
end
