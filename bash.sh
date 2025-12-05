
if [[ $(/usr/bin/id -u) -ne 0 ]]; then
    echo "Not running as root"
    exit
fi


git clone https://github.com/TeraBum/microservico-autenticacao.git
git clone https://github.com/TeraBum/microservico-carrinho.git
git clone https://github.com/TeraBum/microservico-pagamento.git   
git clone https://github.com/TeraBum/microservico-estoque.git
git clone https://github.com/TeraBum/microservico-vitrine.git

#Rodando Docker
docker build ./microservico-pagamento/OrderService -t api-pagamento

cp .env ./microservico-carrinho

docker build microservico-carrinho -t api-carrinho

cp .env ./microservico-estoque
docker build microservico-estoque -t api-estoque


docker build microservico-vitrine/Vitrine -t api-vitrine
docker build ./microservico-autenticacao/UserService -t api-autenticacao

#docker login -u joaogabrielbiel

# Tag each image with your username and optionally a version
#docker tag api-pagamento joaogabrielbiel/api-pagamento:latest
#docker tag api-carrinho joaogabrielbiel/api-carrinho:latest
#docker tag api-estoque joaogabrielbiel/api-estoque:latest
#docker tag api-vitrine joaogabrielbiel/api-vitrine:latest
#docker tag api-autenticacao joaogabrielbiel/api-autenticacao:latest

# Push all
#docker push joaogabrielbiel/api-pagamento:latest
#docker push joaogabrielbiel/api-carrinho:latest
#docker push joaogabrielbiel/api-estoque:latest
#docker push joaogabrielbiel/api-vitrine:latest
#docker push joaogabrielbiel/api-autenticacao:latest

#Deletando arquivos do git clone
chmod -R +w microservico-autenticacao microservico-carrinho microservico-estoque microservico-pagamento microservico-vitrine
rm -r microservico-autenticacao microservico-carrinho microservico-estoque microservico-pagamento microservico-vitrine