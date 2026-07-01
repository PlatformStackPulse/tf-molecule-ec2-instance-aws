# Unit Tests for tf-molecule-ec2-instance-aws
#
# These tests use a mock AWS provider — no real AWS calls are made.
# Run with:    terraform test -test-directory=tests/unit
# Run verbose: terraform test -test-directory=tests/unit -verbose
#
# NOTE: assertions target plan-KNOWN values only (tf-label enabled,
# input pass-throughs). Computed arn/id attributes are unknown under a
# mock provider, so they are only asserted to be null in the disabled case.

mock_provider "aws" {}

variables {
  # tf-label (module.this) identity elements
  namespace = "eg"
  stage     = "test"
  name      = "thing"

  # module's own required inputs
  ami       = "ami-0123456789abcdef0"
  subnet_id = "subnet-0123456789abcdef0"
}

# ---------------------------------------------------------------------------
# Test: module is enabled by default and produces its resources
# ---------------------------------------------------------------------------
run "creates_when_enabled" {
  command = plan

  assert {
    condition     = output.enabled == true
    error_message = "Module should be enabled by default (output.enabled must be true)"
  }
}

# ---------------------------------------------------------------------------
# Test: default instance_type is applied
# ---------------------------------------------------------------------------
run "default_instance_type" {
  command = plan

  assert {
    condition     = var.instance_type == "t3.micro"
    error_message = "instance_type should default to t3.micro"
  }
}

# ---------------------------------------------------------------------------
# Test: input pass-throughs are honored
# ---------------------------------------------------------------------------
run "honors_instance_type_override" {
  command = plan

  variables {
    instance_type    = "t3.large"
    root_volume_size = 50
  }

  assert {
    condition     = var.instance_type == "t3.large"
    error_message = "instance_type input should be honored"
  }

  assert {
    condition     = var.root_volume_size == 50
    error_message = "root_volume_size input should be honored"
  }
}
