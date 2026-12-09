Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815213;
	b=bIgc1JNZLzW6CR+03S4FJwiKMhxNXI0wvEhdY1z5TDxOfdmnClf+PEdJ0kKieV+IBbe0
	 cdOdypdtkph4QT+oPoJBSiV4bV9xWNrpJz/ovKmXHiffIYef+m79A9ViVzoV0FsUrk9gt
	 V8mrE9RNlNVJZ95y6yjuG5iyq8vkhyatGMx6vi/qddgiHGydCLrhAxfA4+k651PnS+Nvt
	 fWJUmvNerwxeNTsdn6/ajqfP/bUI1ku5AobOUYBYJ9eC1XHKCVy3u+Epw5ZbTRel5cI+c
	 tQAXjPNpydfKpUPSCDEd80hrflWjsFYaX7kWKXT2+/fkvu2qblFbrjItPbHawKCGa1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815213;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=aTCjPqrBClYTxz8CbAJBqM52R5Q7i90J6IztdAwmPE4=;
	b=h1zebA17Ub4gHJA3LMs4KxDAcQHh2OJuU/ShY0NS7cnU1wmhM33sxB4TCIU45qVu+DBS
	 bTPjaNvgaoqx5ibPzbCWykANdGh+nlRGmTPTiDaC83Ea7IL55vCNiMY9LwMBB3s8REnQS
	 tAYn4dWwAy7k69bW4xear3ED7D9605Ac1L73SE7zIQwXenMSmtwhf0pxqSSrjY79H9hRR
	 XaAvDlXgMHx4NXXvSdRmSiCXYE8XSrfhUlcw6HuBXdpwElE6onwidy/Q/Op7wxZd2yHYD
	 xlsJslJXD6Qs5Ty4JZQuuReSHw6uwddZlqUjb5lbWedOY4n7fzAkoAKtno9oaaZAaYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bmE8g2Nz;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6D77606A330
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 11:20:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6D77606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=bmE8g2Nz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796815212;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aTCjPqrBClYTxz8CbAJBqM52R5Q7i90J6IztdAwmPE4=;
	b=bmE8g2NzYcNy4xX9BFgeNn4JX4x4j4xDdD2a4+8EmsZYwXsNOEJrYwX8mypLMz7N+Vmdes
	o3kkRSrT6HYXAiTZWkUExqvftB2qgSwOFdTUDhVJlMH6T7vCtuBrPCi9oGaJBpZDp4zXhh
	DhwIqB0bZoXTvcqWwXfXsDYhu9zN0aY=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-347-bxEIxYuXPvWyfY2dirHDVA-1; Wed,
 9 Dec 2026 11:20:08 +0000
X-MC-Unique: bxEIxYuXPvWyfY2dirHDVA-1
X-Mimecast-MFC-AGG-ID: bxEIxYuXPvWyfY2dirHDVA_1796815207
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 66A09193DE25;
	Wed,  9 Dec 2026 11:20:07 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 17E01195605E;
	Wed,  9 Dec 2026 11:20:05 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v2 09/10] ice: program multicast magic wake before tearing down the main VSI
Date: Wed,  9 Dec 2026 12:19:56 +0100
Message-ID: <20261209111958.1145471-4-poros@redhat.com>
In-Reply-To: <sashiko-outbox-256174@kernel.org>
References: <20261207102028.1027184-1-poros@redhat.com> <20261207102028.1027184-10-poros@redhat.com> <sashiko-outbox-256174@kernel.org>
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

On Tue, 08 Dec 2026 10:22:03 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can calling ice_setup_mc_magic_wake() before ice_unload() allow
> ice_set_mac_address() to overwrite the firmware WoL flags?

Without the patch the function returns before it sends anything, for
every port. If the Manage MAC Write that bonding triggers on
unregistration drops MC_MAG_EN again, that port ends up where all ports
are today. It is not worse than before.

> While vsi->netdev is still registered, ice_setup_mc_magic_wake() also
> reads vsi->netdev->dev_addr without rtnl_lock() or netif_addr_lock_bh(),

ice_suspend() calls it with the netdev registered and without RTNL too.
The read of dev_addr and of wol_ena is the same there.

> Calling ice_setup_mc_magic_wake() after ice_unregister_netdev() completes
> and before ice_decfg_netdev() frees vsi->netdev would avoid both the
> NETDEV_UNREGISTER overwrite and the concurrent netdev and ethtool races.

Both are inside ice_unload(), which devlink reload uses as well, so that
means splitting it. I would rather not do that in a fix. The bonding
case can be handled on top.

