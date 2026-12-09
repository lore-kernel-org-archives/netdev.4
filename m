Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815210;
	b=fkEqpsndwahT/IJO7A9gZKHUr73yrFixH3lES63xopQ2kCrJ8PlWUMFOgExZvOew2BEg
	 QV/J6baIAQ3JEilHybE70mbt02ubnrEeEChfgiZvRD2se8CoHkZKecFvuYML3jME1Pan7
	 52KmEsyRiEt3x5uz76IlSC3tyR9/0McrOWRncpeZibkCfxDTDGzFBpge7cpUlwqblhw/t
	 kJd0SOqI/SrTekBSEFvm7cIHTDg1b04uZ19GGsPhbFz1PC4jqU+fJWQT+M42z4soh46t6
	 E1MXIuS3JqWFF7fdTnamxL44o3JEbDDzrxEdS2yOIoi3xhHbD3Sq1yU2HsfbPWNTKUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815210;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=17PZV3LGEIq95VGYVSwoOXNxHHqZ6XSWXwtiBHsSxec=;
	b=BJ3b45epuWsrqeorKX5GLcf6Xz/miUwVBs6IaJN+cCiZXrn7YbR8y0rwcSLqVlrfAgz7
	 cfSUikpN137LgBUVLYWj808kURXZcvH6RIHdJVPyW3NiK92UUWyClBVnZ1bnTCFSUsyT8
	 nPw5ikJuG0DnDNRQ6NvR3tPNfpnbetgJ6Lq5eloiuk15ZA70bFxwY0P28Vj75qTyqFZ0i
	 verwjU+xBsC4lWotEn+I8AKvjUjvSKJ+hQ/mW3LKH731XUcrQ1QzYF4Vm/4nEK5o+5hyu
	 4PFA1qs6Uo3gqTK7tMpbuF6xQ2bYAdh/RjArtHmZqaZNaAEzEG0wS9LlSONg3nI5+0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=a30EduIJ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B86D606A69C
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 11:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B86D606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=a30EduIJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796815209;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=17PZV3LGEIq95VGYVSwoOXNxHHqZ6XSWXwtiBHsSxec=;
	b=a30EduIJQ2Yj1WJyhJoLPGqp7Ayj2B2OjO7dYFavzxzKEbcJq8ji9Wq7+di6jNQHCRimNc
	HH9kloNxb/qs/zhL6ucjYn48PmkP67rY4me8uCnj5Sg4KM9pem9G2GVjbmxCgNxeSRZ7GS
	wLY4XfKB4jhHEIETwf3xSt5ShduZOEY=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-606-oFZurI4GMN-Xd1LeaCrA4A-1; Wed,
 9 Dec 2026 11:20:06 +0000
X-MC-Unique: oFZurI4GMN-Xd1LeaCrA4A-1
X-Mimecast-MFC-AGG-ID: oFZurI4GMN-Xd1LeaCrA4A_1796815205
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 9861D180A228;
	Wed,  9 Dec 2026 11:20:05 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 5F472195605E;
	Wed,  9 Dec 2026 11:20:04 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org,
	intel-wired-lan@lists.osuosl.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v2 07/10] ice: take the switch rule AQ error from the response descriptor
Date: Wed,  9 Dec 2026 12:19:55 +0100
Message-ID: <20261209111958.1145471-3-poros@redhat.com>
In-Reply-To: <sashiko-outbox-256172@kernel.org>
References: <20261207102028.1027184-1-poros@redhat.com> <20261207102028.1027184-8-poros@redhat.com> <sashiko-outbox-256172@kernel.org>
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

On Tue, 08 Dec 2026 10:22:02 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can this miss MAC filter overflow handling when a shared MAC filter
> exhausts firmware VSI list replication resources?

[...]

> Because err is -EIO, ice_vsi_sync_fltr() skips forcing promiscuous mode,
> re-arms the filter changed bits, and causes ice_sync_fltr_subtask() to
> retry endlessly while repeatedly logging "Failed to add MAC filters".

There is no endless retry. __dev_uc_sync() and __dev_mc_sync() count an
address as synced once ice_add_mac_to_sync_list() has queued it, so the
next run of ice_vsi_sync_fltr() has nothing to add and returns 0.

Nothing is forced on in the overflow branch either.
ICE_FLTR_OVERFLOW_PROMISC is not read anywhere else, and with
promisc_forced_on the code below only acts on IFF_PROMISC, which the
overflow does not set. What a failed VSI list allocation loses with
this patch is the "Reached MAC filter limit" line.

> Translating LIBIE_AQ_RC_ENOSPC to -ENOSPC on allocation failure in
> ice_aq_alloc_free_res() would preserve the overflow path.

ice_aq_alloc_free_res() is a common helper and the translation would
change the return value for every caller. That is not part of this fix.

