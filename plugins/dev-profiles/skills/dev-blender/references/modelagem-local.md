# Modelagem local: escolher o fluxo pela entrada

O comando /dev-profiles:dev-blender aceita descrição, referências visuais e assets existentes. São modos de trabalho escolhidos pelo conteúdo do pedido, sem outro comando, instalação ou serviço de geração.

## Descrição sem imagem

Identifique objeto, uso, estilo, dimensões e partes funcionais relevantes. Se não houver medidas, adote uma escala coerente e indique a suposição; pergunte apenas quando faltar uma decisão que muda materialmente o resultado. Construa primeiro volumes e silhueta com operações de malha/modificadores/bpy adequados à forma. Mantenha parâmetros úteis e um mestre editável. Não exija imagem para começar nem envie a descrição para uma API de geração.

## Criação a partir de imagens

Reaproveite blender-image-to-3d já existente quando o pedido for criar ou reconstruir um modelo guiado por referências visuais. Leia as partes pertinentes desse fluxo e confira os critérios de revisão que realmente se aplicam. Identifique vistas, perspectiva, escala e elementos que não estão visíveis. Uma única imagem não define o lado de trás: registre o que foi inferido. Compare renders ou vistas equivalentes à referência antes de detalhar. O processamento e a geometria usam Blender/bpy local; a skill não é Meshy nem depende de uma API 3D paga.

## Edição de modelo existente

Inspecione o arquivo e a peça correta, transformações, materiais, modificadores, armature e shape keys envolvidos. Preserve o original e limite a mudança à causa do pedido. Uma imagem que mostra um defeito serve como evidência; ela não transforma automaticamente o pedido em reconstrução completa por imagem. Pesos, UVs, retopologia e exportação usam apenas a operação local pertinente. Não inicialize uma cena nova por consequência de corrigir um asset aberto.

## Revisão e entrega

Escolha vistas e medições que permitam avaliar silhueta, proporções, normais, UVs e materiais afetados. Para áreas articuladas, verifique deformação em poses pertinentes. Salve o mestre .blend; exporte uma cópia e teste reimportação quando fizer parte do pedido. Registre caminho, unidades, suposições, verificações realizadas e limites. O MCP fixo deve estar conectado ao arquivo certo; uma ferramenta conectada ou um render bonito não comprovam todos esses critérios.
