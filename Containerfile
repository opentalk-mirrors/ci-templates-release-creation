# SPDX-FileCopyrightText: OpenTalk GmbH <mail@opentalk.eu>
#
# SPDX-License-Identifier: EUPL-1.2

FROM git.opentalk.dev:5050/opentalk/backend/containers/rust:1.94-trixie

RUN apt --update upgrade -y
RUN apt install glab just

RUN cargo install cargo-edit && cargo install --git 
RUN cargo install --git https://git.opentalk.dev/opentalk/tools/check-changelog.git opentalk-git-cliff
