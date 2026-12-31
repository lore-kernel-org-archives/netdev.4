Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798751409;
	b=tOpKf3XvrAfpY1uYXw8DJKVeY57kf2/kJByvpClv2kK1CG4Z5BsmYjeXLOKBO4Vif8kG
	 CxXtsucsGuYAe9Fq/hIEtEqYVDnuDIhb1Yww0ElSCHjl6iuBfx6wvj1oJqtkT2IT/+M4X
	 U2TYboLEmEiaww1tG79AcWfm7feCkBWqIlSYoMFzEuTAswh46rGOQSIQvbJinJm4Lu7VL
	 mi/SlQWun8NTLEb+/iLvOqEOoOUWjc6XwolRa4yL1UEbf/1uL9Rl9d0KyZglT9SBGi94V
	 SPgMCpIdIi+eVnm3/gcL8/5ac1q248wVIKOxTE43UgrWdd1koV4kStdK5j3g+6228EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798751409;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W5GFOIxsHGHlFB8KS1ppG8/cKqjle9ZjF1/awKv8I5k=;
	b=4wbQMXnZkzUsdTOqjq+IvZNWA+6IA2OTBTE7PhXef/jo94e7KSW/HNfCjHsd2a0QSnSM
	 F6xn9SHgZn0PGsiGboJOZvRIUMHV1eGSORlQH534mE2KuvoIW9r4IdkY2z0fYv25SXKvd
	 BnlhJKAMNiQP5JZ1JAykVuhMqm7I5kYluBfG1xXD5dp0CVR7QLm8dNZ8EVUzlgrsM82PE
	 eQCAHLYT5CFcSLcSwl3mpTU28SeYF+Sn/7UCxdKHmUVyvLX1K8gbGs9pf6xtKhmdmJnnE
	 eW9b/i8JOSSAKHhVg9P1r72mDZCSh5EanYDQN0pdYoskZKVfrAuh2tNQEBwgdJuZuQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=t4t.net;
	spf=pass smtp.mailfrom=t4t.net;
	dkim=pass header.d=t4t.net header.i=@t4t.net header.a=rsa-sha256 header.s=fm3 header.b=wjIDPXRI;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="yQ/gafof";
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA237606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 21:10:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA237606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=t4t.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=t4t.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=t4t.net header.i=@t4t.net header.a=rsa-sha256 header.s=fm3 header.b=wjIDPXRI;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yQ/gafof
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id EE0ECEC0210
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 16:10:07 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Thu, 31 Dec 2026 16:10:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=t4t.net; h=cc:cc
	:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm3; t=1798751407; x=1798837807; bh=W5GFOIxsHGHlFB8KS1ppG
	8/cKqjle9ZjF1/awKv8I5k=; b=wjIDPXRIeR8d++4pw0U42FxJrmSzopXTgCyWC
	22xqteXh+mHdtq+saQyAtXpyERTYUwrdriYMgRgR3VoLpWBeyd/LAiib9lFXGqXU
	bdOog2654Hkw2Ue4H1rNLeHKGKt/vhZEwKgLmwlohZTBS689tgOu8SJzCroYpSZ5
	0BgeZhLv2ZqtuZ6VGnxBaY8oF0XcVi9Sm0jU8XiQE12arD5DVeyiA/4GmEVAkKDf
	cNjKY9959+npD+vVBVOgC+bB0/tfCgYkiRf8SFyCR996DWp2ZXpfscgVRt5l2RFX
	RanH2J/lUYzKZYd8H3X2Pdcoubs2zbFxS9jJ6TwtXu7PeV4Hw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798751407; x=1798837807; bh=W5GFOIxsHGHlFB8KS1ppG8/cKqjle9ZjF1/
	awKv8I5k=; b=yQ/gafofqL0zKQwtohNWT1KzoXF55IOA8KHlkPAGqbW1DUMZZSH
	kpGhsTh83zZjlFbQcfINsEnkwr+VR6pzCufgj7NaxHnaqFCuCemdyePSSu5QLDYo
	U74VDPtJwr/pwr7iHGSbRwdg5rQoNsYfLCAtgoWPWI3Z032kyEjK6bV2zziLRH9l
	hWmky6zyqphQpkce+wUlKM0NZiVvrpHIY1STmu6PCBcoYnVDsIjyZ05hbkXPMgvd
	Spy5QAL5z+GSsr95VmvantvOqydIm4PSSTVlXvGBPLgfR2VGNLyeKrjWONhgurEy
	ime0sNadQZvIBL0L3FL+XnLkVAWIp2xL1kg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=t4t.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798751407; d=t4t.net;
	mf=PGVsbGllQHQ0dC5uZXQ+; rt=PG5ldGRldkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:C51xCcHrnUGITg8HnGrzPHU9abUi02vxTXd9OP2Fr0JFgpx
	gq1jvRbKLN9HkOIBfxeQwuObUD0PmDEZX2qT9OA3/YAJnbUeA9dWfwxgYr1yyKAg
	S3S6jYoH5Vv2e4wgkAWtPb5XpAWudzoP6RqFQeWW5Tsc3xV3PAVPE5pBfyagknHE
	TU/eQpvzHcHluhRfQsvci6qUpvZtakQkJABvyg/fQ9a95ftZ8QJ/r04DcUenqZTj
	Wav+a7uaNWZpUvrwDMP1eZ3Z40r/dfzrUQ6CLlfOSY6f6PDuyjgIIxme8e7DNTZ8
	JgRaeeq/3WirDsfIFK6sPqP8W3LV42lzjf2p8mg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:JSBxuc1lbSO1fKESuQU6z1qtAgWRtMRHYoiHxm9TTbo=:g142xmfu75YdrEXErbQNy4xGU0TxZ37eOgcJtmvdooY=;
X-ME-Sender: <xms:r8Q2a2BhZtP5PUYn5vQVLWp8vc3JxFhZV6DzOcvrQFni7kG3iuGz-A>
    <xme:r8Q2a3BVAWgjiu5VCk38kXSE_fI6RBoedHWvNRMkTMZSgH6go5UKQjHWmP-DLQA52
    ykg8C0R2UgktXW0FRZkIEmzErdvZvx7QAPwLh-W4sWuUV7s0NsPpUIw>
X-ME-Received: <xmr:r8Q2a3kLfvfPe-jTXemxLzDZ-GI-AOQleFLZHLPb8J1gyJzDW9LtZDrblaDK21wQVtPYi-ft6-Wi9iYav7fVYZRNZw1enooXm6gAup-TxOZX2FdXcw>
X-ME-Proxy-Cause: dmFkZTGMHmhb4G8jszN+xN5OfC07Ou4E3iwJejM+B2kntAWcPDLPiPpZHUY9r80YegImnc
    FkSRHuc9KpvMPU3IfzNc0905YBd+RPUqNajLkWDdTwpqhOAUfIo0aSgSWKkSZb6OHNZlq0
    vkbluf0UL8Fs6vqfQWaLidmp8TNo9P9UbyqlpLl+QJJEPq7cv32ctq/6JOG8CMIZLe3wHM
    WNegsm9Y4UCEq2pe2kH8bibqWH+YYwSQxUbwQP7ZXUjbyXu2be3PqegADqXAE3uAcEPcB1
    RMOJwhK25NbQfxmaMXjyfEtY0XXRKoCs6qNlUiGKbzSg2FpwkTpqVs+C1qnPJAWqXedVJ2
    x85x4dDx10N/AnQOnIiH4A0GQ4kbCCbDOnyACAYRANXMiSSltXj3yJgjnMZPJ9DSy6RcdY
    j+DcHJpowmbNAGcZRsqHoiCvfSHoXYN28bpar7QvFvsu+R9XJPeLc1NjnO7l9/9XcT1Jgg
    aYawqoTA5RWwyP9bzItrHBQUWWUbWkn2AXyJx892L3y6BrJTF0U0Z6tm2j3wpYzduuYTHb
    9Dg7o/GJ/X6mXpfCXYx3zm2m0m96Hdy/I1yGfuKw2Q9KOS3gfE45IIVRpwzn3zLhmYYQp7
    HBqRhxWEaor0vFOAuNUKC8Aymu6xjLOIccaEe3csTFy6wPd+uHfZzQ3wiPnQ
X-ME-Proxy: <xmx:r8Q2a3jkLy4XeNh5QofIyHjis4ySkvmO5Rot1Die83KqQDm1WUQrpw>
    <xmx:r8Q2axj6NdrTnfN2dTrfTJPElygedFe4CKpg_DqTA8xIcX4yxkPLww>
    <xmx:r8Q2a5v_kmO3VcbuF-Y6-7lAqVqj_uIz_1DHUTCnl5O97QTeWipe6w>
    <xmx:r8Q2a5tkl0tgCRr5WgZsjrWs5wjZc3ioiqhhKOAL9sM4vFOFk82GeA>
    <xmx:r8Q2azp9Yx_-fvoz1J-8XLs4eum7OZKEzFTvkmkdzO8as_deP1p8Or9E>
Feedback-ID: id3064826:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 31 Dec 2026 16:10:05 -0500 (EST)
From: Ellie Ford <ellie@t4t.net>
To: anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com,
	jacob.e.keller@intel.com,
	intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org,
	aleksander.lobakin@intel.com,
	maciej.fijalkowski@intel.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	Ellie Ford <ellie@t4t.net>
Subject: [PATCH iwl-net 0/2] ice: fix switchdev bridge port VLAN NULL deref and VF reset loss
Date: Thu, 31 Dec 2026 13:09:26 -0800
Message-ID: <20261231210928.37289-1-ellie@t4t.net>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This two-patch series fixes two closely related switchdev bridge port
VLAN bugs introduced by commit 2946204b3fa8 ("ice: implement bridge
port vlan") on Intel E810 hardware:

1. ops_unsupported is missing .clear_port_vlan = op_unsupported, causing
   a kernel NULL pointer dereference (RIP: 0x0) in
   ice_eswitch_br_clear_pvid() when a VF VSI's VLAN ops have been reset
   to ops_unsupported.

2. ice_eswitch_br_set_pvid() does not record the configured port VLAN in
   vf->port_vlan_info, so any subsequent VF reset (guest iavf reload,
   FLR, or host VF MAC change) clears the hardware port VLAN and leaves
   the VF transmitting untagged while port->pvid remains set -- which is
   also what causes ice_eswitch_br_clear_pvid() to hit ops_unsupported
   on teardown.

Both patches were tested on an E810-XXVDA2 (switchdev + 802.3ad VF LAG)
with Linux 6.18.71: VF resets now preserve hardware port VLAN isolation
and bridge VLAN deletion/teardown completes cleanly without oopsing.

base-commit: efbde24d4ad31c5bcf05e082a1fb1d932b1c35c3

Ellie Ford (2):
  ice: set clear_port_vlan in ops_unsupported
  ice: persist bridge port VLAN across VF resets

 .../net/ethernet/intel/ice/ice_eswitch_br.c   | 34 +++++++++++++++++--
 .../net/ethernet/intel/ice/ice_vsi_vlan_ops.c |  1 +
 2 files changed, 33 insertions(+), 2 deletions(-)

-- 
2.56.1

