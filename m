Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815208;
	b=EBPGp6CC4fdeyxCLnhQ57uVTs98JbbvO1p+NDwhJTpCbI1MzV1/w93DmbFlgyoTNAY3E
	 q6bX0phUR123Xoq4dWZJAesn6ll05Vh3LM6ximteNMoJU+Jy6qkeqieMduYtZ2NSjoikm
	 yks52vLpnT5XdWkb99XylBSz7xQXMbxqodyEnCMB5LYvoLfetKTCZPluJ1duGsrVNOS99
	 l1jcnrNTzoNelsZIYiUetYDvD28ynz56GZgYWUiLy+mKy0NKGoEUjtXZhFMpbcVa0FR6O
	 S0y5Z0qTDO1XzkKcua0IGz1ayU9QvfTDXItCOMFWWestW8rylSB8kLaP42YJUXZhbdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815208;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=fSN3fol/hk0cHkOa1j33vDoMtpyPLE8RDUoLXDSauZw=;
	b=JC4tGSfDzvZGr+XJKY0CNi6KcPNUAX5r+Cd5yxJdW0GAnU58iqefuamd/r+c+V2EuY5X
	 9s/mTtMBkD6R2MLehJH/cWxi3LraQnn65CMZSdvwbDTr/TfbxJiR2l8uRYguypad2DHS9
	 gVCGaDoZW28JlPIBs0Al05TS+pFypkfI6ygYtJ3U4Nj9+/SE5DmU8KVNn0+hH1oTl3AfJ
	 xjIEvdwTQR8VAGg8J4/QOlF+WluIzlItfKwMnKPjsfc3SkM4F59EvM5ebjFyY7oX/9s10
	 GTJwiehR2uN/+9uJGseGW+GcKKfkf8KAOK05e0r5bV/3W/YBPcbgvsi66veFz2K/xyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WSpHxP0M;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31AE0606A685
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 11:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31AE0606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=WSpHxP0M
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796815208;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=fSN3fol/hk0cHkOa1j33vDoMtpyPLE8RDUoLXDSauZw=;
	b=WSpHxP0MkwqXNt8eAQ7Fis69vo3js53iekXWEj4NT6fxQYjkw/n3QtZFF5nqu24bz4fFVM
	UXqqw8/Z5ZwTeDMDhBq7vpcWfOsENomRioZsb/YhNuUGjjozKP4vbYLYmgM6Hro/eKCq7N
	LLtd+QG+o+m2e7HLpqVTOGYTxLuUMRc=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-578-STNX-3xCNJeai113BJsh4A-1; Wed,
 9 Dec 2026 11:20:03 +0000
X-MC-Unique: STNX-3xCNJeai113BJsh4A-1
X-Mimecast-MFC-AGG-ID: STNX-3xCNJeai113BJsh4A_1796815202
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 217A0180886D;
	Wed,  9 Dec 2026 11:20:02 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id D7C0C195605E;
	Wed,  9 Dec 2026 11:20:00 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v2 01/10] ice: replay UDP tunnel ports after a core or global reset
Date: Wed,  9 Dec 2026 12:19:53 +0100
Message-ID: <20261209111958.1145471-1-poros@redhat.com>
In-Reply-To: <sashiko-outbox-256166@kernel.org>
References: <20261207102028.1027184-1-poros@redhat.com> <20261207102028.1027184-2-poros@redhat.com> <sashiko-outbox-256166@kernel.org>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

On Tue, 08 Dec 2026 10:22:01 +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Is udp_tunnel_nic_reset_ntf() called too late in ice_rebuild()?
>
> Earlier in ice_rebuild(), ice_load_pkg(NULL, pf) clears hw->tnl via
> ice_init_pkg_hints().  ice_vsi_rebuild_by_type() then replays advanced
> switch rules via ice_replay_vsi() -> ice_add_adv_rule() ->
> ice_fill_adv_packet_tun().
>
> If any VXLAN or GENEVE rule is present, ice_fill_adv_packet_tun() sees no
> open tunnel port and returns -EIO, aborting ice_rebuild() and leaving the
> interface down until driver reload.

This is not new. Without the patch hw->tnl stays empty after the reload,
so the replay sees no open tunnel port either. The patch does not touch
the filter replay. It restores the ports for the parser, which is the
case from the commit message. Replaying the ports ahead of the VSI
rebuild reorders the rebuild and needs testing with offloaded tunnel
filters, so I will send it as a follow-up.

> [Severity: Medium]
> Should this check !ice_is_safe_mode(pf) before calling
> udp_tunnel_nic_reset_ntf()?

Will add the check in v3.

> [Severity: Medium]
> Can calling udp_tunnel_nic_reset_ntf() without rtnl_lock() trigger a
> use-after-free on dev->udp_tunnel_nic?

Correct. utn->lock does not cover the lifetime of utn, and the stable
trees before v6.17 still have the ASSERT_RTNL() in
__udp_tunnel_nic_reset_ntf(). v3 will take rtnl_lock around the call,
the way i40e_rebuild() does.

