Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646640;
	b=JH0ADHJZrZ8bpiOb+wmJi8hrcd6Po+R4HNbgas0ayqhXhZuA21oyWg4hw/z19IXj7y4N
	 PIPGa4Hrdx/iIMIY5BTi1nFj7wksEVibkWIOrUYeoOWc7ik5v/RLTIdJuqv+4s7dlu+d3
	 6MuP4Oj3XNRXbUpn5Dv8VejY0j4GiGJHW0VUELIlcbWir93CuMwipASa+HQMjjenMjgn7
	 2/IFgrvp/E6OuU7PrWS0nWDZ3qqx7ITJzj82MhXMPb8cm1PhOUGyAGkRFWKO6gVnkpx5U
	 edcUn/cvfADFaNQNiToXdgQZTKbdV6rIZDRKQ/zMUqjoHTavz3NB+H2Nd18FcE62W0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646640;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RbTb2aybjirMXve3LnTKUS+dcgA3KPZ4Nn1VAu22KPs=;
	b=uf8Nt7olER/D/uwGsHGe3ZUwaqTAgAObEx/h1aZpGnzJ0oaTSi/f9VQJwnw9vq9L1EWf
	 hk1o3QmEnwYSgatWNvswvW572BObypqlR6GjcJkARdt7TZt76y0kJgLY96gtdUtIbG95F
	 NUKDou3VJi+hFR1UTx6lNL6sCZnlbq1eHtpoM+XxPk9WcfYH6Oiq+BZtg0Y4iL/EQwS7w
	 2aH3AcpxxMDe+F8Yls+GSmiPEgfqpkPTT3JSiZZWWkazWrNBi/7oRpuRiBf6f8YkqvGH3
	 IzyUiHBd2T2Pg4zJZAyM4yI2/kaHeDgD75dTyktMSS+NAubgejXsP5fg0/d5Y1BVf5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kinetics-systems.ch;
	spf=pass smtp.mailfrom=kinetics-systems.ch;
	dkim=pass header.d=kinetics-systems.ch header.i=@kinetics-systems.ch header.a=rsa-sha256 header.s=protonmail header.b=lD+OQeEV;
	arc=none smtp.remote-ip=109.224.244.118
Received: from mail-244118.protonmail.ch (mail-244118.protonmail.ch [109.224.244.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09C7A606A31F
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 16:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09C7A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kinetics-systems.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kinetics-systems.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kinetics-systems.ch header.i=@kinetics-systems.ch header.a=rsa-sha256 header.s=protonmail header.b=lD+OQeEV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kinetics-systems.ch;
	s=protonmail; t=1798646635; x=1798905835;
	bh=RbTb2aybjirMXve3LnTKUS+dcgA3KPZ4Nn1VAu22KPs=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=lD+OQeEVUDQ20KEmJQwlhmdF3v87gMA77F3LeXKHEbm1ajIQpF50PaVBqc5LFU+AL
	 Bxk+FxggTzyWYaIUQzeys3rGnDxF/e1Re+L/kVSPcSexidoBaxv6Y/DgEZJ+C9W0z7
	 rlPL3d5czdXg5fIWlgFIWKqu+dBK+LqPs2W1sfxw92VoWJnRHREhgtBmOohU64lwjR
	 CfFvldwJ76YdyDIg97uc/ux5/DrqbccMtEosI90G5WYeOzxDaf63DpC7DT73nnISv9
	 xuNw3XDse8GDFDI/dzuDQ4gvqJ8casgkJbCMnQEM+qxYL6D36wgPb6ZOsWeh1NR7k0
	 TewOrimp5f5tQ==
Date: Wed, 30 Dec 2026 16:03:49 +0000
To: Jiri Pirko <jiri@resnulli.us>
From: =?utf-8?Q?Daniel_L=C3=B3pez_Gala?= <daniel@kinetics-systems.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
Subject: [PATCH net] team: require CAP_NET_ADMIN to join the change_event multicast group
Message-ID: <179864662381.3979270.10603040572603256224@kinetics-systems.ch>
Feedback-ID: 224196780:user:proton
X-Pm-Message-ID: cd4c2fe4e475dba8c56522390492c44a663277a2
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

The team generic netlink family sends a notification on its
"change_event" multicast group whenever an option or a port of a team
device changes. These notifications are built by the same
team_nl_send_options_get() and team_nl_send_port_list_get() helpers as
the replies to TEAM_CMD_OPTIONS_GET and TEAM_CMD_PORT_LIST_GET. They
carry the option values, the ports with their link state and, in
loadbalance mode, the traffic counters per hash and per port.

Both GET commands need CAP_NET_ADMIN, but generic netlink lets any user
join a multicast group by default. So an unprivileged user in the
network namespace of the team device can read all of this.

Such a listener can also disrupt changes made by the administrator.
TEAM_CMD_OPTIONS_SET passes on errors from sending the notification, so
a failed delivery ends the request with an error and skips the remaining
options.

Mark the group with GENL_MCAST_CAP_NET_ADMIN, as was done for gtp in
commit db627e71b6da ("gtp: Require 'CAP_NET_ADMIN' when joining the gtp
multicast group") and for l2tp in commit 41055751bb7b ("l2tp: require
CAP_NET_ADMIN to join the l2tp multicast group").

The group flag checks CAP_NET_ADMIN in the user namespace owning the
network namespace, while the GET commands need it in the initial user
namespace. Every process that can use the GET commands can therefore
still join. libteam sends TEAM_CMD_OPTIONS_GET right after joining and
gives up if that fails, so it already needs the privilege.

Tested in a virtual machine: root still joins the group and receives the
notifications, uid 65534 gets EPERM, and teamd, teamdctl and teamnl work
as before.

Found by Kinetics (https://kinetics-systems.ch) using automated source
analysis.

Fixes: 3d249d4ca7d0 ("net: introduce ethernet teaming device")
Signed-off-by: Daniel L=C3=B3pez Gala <daniel@kinetics-systems.ch>
---
AI was used to find this bug, write the patch and changelog, and run the
tests. I reviewed the change and ran the test myself in a VM.

 drivers/net/team/team_core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/team/team_core.c b/drivers/net/team/team_core.c
index fb8ac43f4..5040cd575 100644
--- a/drivers/net/team/team_core.c
+++ b/drivers/net/team/team_core.c
@@ -3042,7 +3042,8 @@ int team_nl_port_list_get_doit(struct sk_buff *skb,
 }
=20
 static const struct genl_multicast_group team_nl_mcgrps[] =3D {
-=09{ .name =3D TEAM_GENL_CHANGE_EVENT_MC_GRP_NAME, },
+=09{ .name =3D TEAM_GENL_CHANGE_EVENT_MC_GRP_NAME,
+=09  .flags =3D GENL_MCAST_CAP_NET_ADMIN, },
 };
=20
 static struct genl_family team_nl_family __ro_after_init =3D {

base-commit: a522a9955927556602df5ed2d8be68cd72531f16
--=20
2.47.3


