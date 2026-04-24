cuenta           = "sandbox"
proyecto         = "modulo4-pablocastano6"
key_name         = "betek-modulo4-key-pablocastano6"
private_key_path = "./betek-modulo4-key-pablocastano6.pem"
vpc_id           = "vpc-00f479057476a2db8"

tags = {
  Project   = "modulo4-pablocastano6"
  ManagedBy = "terraform"
  Owner     = "pablocastano6"
}

ec2_config = {
  instance_1 = {
    role_name     = "betek-modulo4-ec2-role-pablocastano6"
    ami           = "ami-0c1e21d82fe9c9336"
    instance_type = "t2.micro"
    subnet_id     = "subnet-00227b47a5f26ec04"
    policy_arn    = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
    policy_arn1   = "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy"
    tagsec2 = {
      Name = "betek-modulo4-web-pablocastano6"
      Role = "web"
    }
    root_block_device = {
      volume_size = 8
      volume_type = "gp3"
      iops        = 3000
    }
  }
}

sg_config = {
  instance_1 = {
    name                 = "ause-sg-sandbox-modulo4-pablocastano6"
    description          = "SG para EC2 del lab modulo4 - pablocastano6"
    vpc_id               = "vpc-00f479057476a2db8"
    projectsecuritygroup = "modulo4-pablocastano6"
    ingress_rules = [
      { from_port = 22, to_port = 22, protocol = "tcp", cidr_blocks = ["0.0.0.0/0"] },
      { from_port = 80, to_port = 80, protocol = "tcp", cidr_blocks = ["0.0.0.0/0"] }
    ]
  }
}
