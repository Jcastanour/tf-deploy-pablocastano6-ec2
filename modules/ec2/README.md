## Requirements

No requirements.

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_aws"></a> [aws](#provider\_aws) | n/a |
| <a name="provider_local"></a> [local](#provider\_local) | n/a |
| <a name="provider_tls"></a> [tls](#provider\_tls) | n/a |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [aws_instance.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/instance) | resource |
| [aws_key_pair.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/key_pair) | resource |
| [local_file.private_key](https://registry.terraform.io/providers/hashicorp/local/latest/docs/resources/file) | resource |
| [tls_private_key.this](https://registry.terraform.io/providers/hashicorp/tls/latest/docs/resources/private_key) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_ec2_config"></a> [ec2\_config](#input\_ec2\_config) | Configuración de las instancias EC2 | <pre>map(object({<br/>    role_name     = string<br/>    ami           = string<br/>    instance_type = string<br/>    subnet_id     = string<br/>    tagsec2       = map(string)<br/>    policy_arn    = string<br/>    root_block_device = object({<br/>      volume_size = number<br/>      volume_type = string<br/>      iops        = number<br/>    })<br/>  }))</pre> | n/a | yes |
| <a name="input_iam_instance_profiles"></a> [iam\_instance\_profiles](#input\_iam\_instance\_profiles) | Map de los perfiles de instancia IAM | `map(string)` | n/a | yes |
| <a name="input_key_name"></a> [key\_name](#input\_key\_name) | Nombre de keypair | `string` | n/a | yes |
| <a name="input_private_key_path"></a> [private\_key\_path](#input\_private\_key\_path) | Ruta para guardar la llave privada | `string` | n/a | yes |
| <a name="input_security_group_ids"></a> [security\_group\_ids](#input\_security\_group\_ids) | IDs de los grupos de seguridad de las EC2 | `map(string)` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | Tags | `map(string)` | n/a | yes |

## Outputs

No outputs.
