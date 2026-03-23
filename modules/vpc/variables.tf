variable "cidrblockvpc"{
    type= string
    default= "10.0.0.0/16"
}
variable "tags"{
    type= map(string)
    default={
        terraform="true"
    }
}
variable "env_name"{
    type= string
    default= "dev"
}
variable "aws_region"{
    type= string
    default= "us-east-1"
}
variable "subnewbit"{
    type= number
    default= "8"
}

