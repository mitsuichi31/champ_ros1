# CHAMP ROS1 Dockerワークスペース

このディレクトリは、`https://github.com/chvmp/champ` をROS Melodicで動作確認するためのDocker環境です。

CHAMPのcatkinワークスペースはホスト側の `./champ_ws` に作成し、コンテナ内の `/root/champ_ws` にbind mountします。`./champ_ws/src/champ` をホスト側エディタで変更すると、そのままコンテナ内のビルド対象になります。

---

## セットアップ（初回のみ）

### 1. ワークスペース初期化

```bash
./scripts/init_workspace.sh
```

ホスト側に次のリポジトリをcloneします。

- `./champ_ws/src/champ`
- `./champ_ws/src/champ_teleop`

特定のrevisionを使う場合は環境変数で指定します。

```bash
CHAMP_REF=<branch-tag-or-commit> \
CHAMP_TELEOP_REF=<branch-tag-or-commit> \
./scripts/init_workspace.sh
```

### 2. Dockerイメージのビルド

```bash
./scripts/build.sh
```

ROS MelodicとCHAMPの依存パッケージを含むイメージを作成します。CHAMPのソースはイメージ内に含みません。

### 3. catkinビルド

```bash
./scripts/catkin_make.sh
```

`./champ_ws` をコンテナにマウントして `rosdep install` と `catkin_make` を実行します。`build` と `devel` はホスト側の `./champ_ws` に残ります。

---

## Gazebo + RViz の起動

コンテナに入り、Gazebo・RViz・全ノードを **1コマンドで** まとめて起動します。

```bash
./scripts/shell.sh
```

コンテナ内で実行します。

```bash
roslaunch champ_config gazebo.launch rviz:=true
```

> **注意:** GazeboとRVizを別コマンドで起動しないでください。
> `bringup.launch` と `gazebo.launch` を別々に起動すると `use_sim_time` の設定タイミングがずれ、
> TFの時刻不整合（`TF_OLD_DATA`警告）が連続して出力されます。
> 必ず `gazebo.launch rviz:=true` の1コマンドで起動してください。

起動後にGazebo・RVizウィンドウが表示されます。

## Teleopの起動

別ターミナルから2つ目のコンテナを起動してteleopを実行します。

```bash
./scripts/shell.sh
```

コンテナ内で実行します。

```bash
roslaunch champ_teleop teleop.launch
```

---

## GUI表示について

`champ` サービスはNVIDIA Container Toolkitの `nvidia` runtimeを使用します。ホストのGPUドライバ（GL/GLX）がコンテナに自動注入されるため、ホストX serverへ直接接続してOpenGLを使用できます。`./scripts/shell.sh` は起動前に自動で `xhost +local:docker` を実行します。

GLX動作を確認する場合は、コンテナ内で次のコマンドを使います。

```bash
glxinfo -B
```

---

## launchファイルの静的確認

```bash
./scripts/verify.sh
```

主要パッケージが見つかることと、CHAMPの主要launchファイルをROSが解釈できることを確認します。
