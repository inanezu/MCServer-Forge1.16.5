# Private-MCServer
[Server software: Forge, ServerVersion: 1.16.5-36.2.42]

Forge 1.16.5 のMODサーバーテンプレートです。起動にはJava 8が必要です。

初回起動時にForge公式インストーラーでサーバーと必要なライブラリを自動セットアップします。
起動手順とScreenコンソールの操作方法は [初回起動.txt](./初回起動.txt) を参照してください。

追加するMODのJARファイルは [server/mods](./server/mods) に配置してください。

Codespacesでplayit.ggの固定アドレスを使う場合は、Codespaces secret `PLAYIT_SECRET` と、playit.gg側のTCP `25565` トンネルが必要です。起動方法は [初回起動.txt](./初回起動.txt) を参照してください。同じ固定アドレスを使用するサーバーは同時に1つだけ起動できます。
