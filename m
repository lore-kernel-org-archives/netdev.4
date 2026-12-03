Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294623;
	b=1nEJPGqglBcCOMQDDYwpHPHQdHon7BI7DBk1XhePmjBKw9fXqTm1t2UU5GlrIkLu+j9D
	 +NGFZCQvP8wixl2J3pPQ3dlyM6jWvD6ngP1+lraSIBME9U7uyNiuKd5kDEQ1Aitl0fMdz
	 v8n0zqVooTH7DB1Jl/yLcgvacKpmuSS97ZDj787mBA9VvbNJ7SI20FSafkMkckdCiH5MB
	 4haJC5/r+wn0r7rZWU3z/7PORZPPjDxyNjrXj1P/G89vhuO7mJK6wxJ7YdWgoGqfoDTWT
	 vKKqmTjxEP4ftyHsnSVHkSwI15Vy/AoltFkZv6KfRopzpxbKrXduSTZPfjWxjpOsJlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294623;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=OATzN3YacwXVdOVH1s0PyJX5yWgwc03ranF2XCyglEs=;
	b=k72jTHtmBC75AdCpVbLkRAFjM5peqpmhpd8pWK+xOc3tem/wD32hpeT59M+Gbncjxkan
	 FkOF/p4ByJiA5hC8nuXZXlAVG48qQURNM5ehurFTD/N/YS2o4Ykj1Kv4Wxlq+MiZQhg3g
	 Mhf5kmSxf9BSS74njGF24BBMh786q5Kurc8STd3OhKJPpGJr4mS4ckMJrmL1Q/rc8vr93
	 8ox4Unkvtjos3T0yc3nCD6cqQv0RXEnMwFmTEq24TP9PGxEQXvKqFNZrhHnZEnRej1JS+
	 7PxEHSDxDwRmb75lfOAq8GcQhkIUry6geYrVDEt6LWUKlkZU3w3gqbfCVt628XCehoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SPqhbny2;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rexBvtzD;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7945A606A322
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 10:43:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7945A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SPqhbny2;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rexBvtzD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796294622;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=OATzN3YacwXVdOVH1s0PyJX5yWgwc03ranF2XCyglEs=;
	b=SPqhbny2AuEKailsQ0by0V0HcRS9EZEgFt/J+ulUnZkJnHJuN3WYxmTiMsNaJc6J87D1nf
	2YeWtBtQr5fvN/Pu9+cf9vku67TyvtdsjmIQZ6YLLSrPI9Ct9JYS+29blyIyKIIO/5lni3
	mK1FvVDpEyCwM2jNaUbemaGKPHITXRY=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-391-HSCksfr6OfikYNu8AlMYNg-1; Thu, 3 Dec 2026 10:43:40 +0000
X-MC-Unique: HSCksfr6OfikYNu8AlMYNg-1
X-Mimecast-MFC-AGG-ID: HSCksfr6OfikYNu8AlMYNg_1796294619
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-48e0461e040so12000004f8f.0
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 02:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796294619; x=1796899419; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OATzN3YacwXVdOVH1s0PyJX5yWgwc03ranF2XCyglEs=;
        b=rexBvtzDiLKoSBqK7pf1kTxX9mgvtCbgPMpVjCN+jM/uz1XpHID5lU0hPg4xC/Qedw
         sXY+/h1YEhniVgqsuRnfNZnb3xqoAtDgrDVVj6WR2cCzWQ6yX1nbP0K1FmFi9NxyCSpG
         CBDUqtsUYkB++F6iWN7DYk5iH55U94DiOzxGu+R5najPVGM14LbKW4u/CfSYrUaKdEl8
         ZLp3U8Jq0QwRFUvDlcN8BaaBIAiHpwW3WDlxrnsoawrXl+i7xHCBA1GT86JhL0t1ZAga
         AgHPwCcnb4whr6HeRDbZ3mvG67F0cPD0R0vlnv1lNbkdkNPxilhfrJYD3vl1U2ghvShY
         GGXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294619; x=1796899419;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OATzN3YacwXVdOVH1s0PyJX5yWgwc03ranF2XCyglEs=;
        b=RgFFbE5+sJ1AEr9+mQGo9hsI9MK47U+G+KoYcb0H3f47pyLgKfeAxxtF8v+TMtDqk/
         nigsSu0TO9ALkQyocSoINMhtOSNuZBImzshUSu48JGy+o0TlGF1aPI21cOTQjWfG+a4t
         9xRNLxS2W3c8Rnnj6B4/2Hwwj3hxSsZ7Ic2XSKY5YwBmZq4cfPzbmJmTs0UoVNKXhMFf
         55FYsAhMSZ3qW7lmS2P35L/4iuUv+je/tjFQHuCWg5JFR6k0JMYse+15sWfeciBvs/um
         OWOKex3+C5t7L3sNZo+HXUdGiPEaTSg6GMHaL0AHSCLC0VyOY0zkjWPQvmkkQLRKw1v0
         lcRg==
X-Forwarded-Encrypted: i=1; AL+hErH7d62n+XB6lGmY6R+dWhWJWAqW1YPBqB5smuON84CiaurEkQe9reikc850y5hE6YKQJUz4cqU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dBbmsbv+r2ElwduwmhZ8uEjrLBpe3tp8quaEyYVluJwT28P4O
	midQ3MkAgrMpmTarqFpyPj7hW10pIP5hI5DBUDpBoEWUm9lY4Nw2lEsESZumAIYQgJF3OFEljDL
	jbSw74zIRJIWA2Jw0o5zOXmbQPmWOjtLKErHmrmmRSbrVFF0B/tkN1sIBwA==
X-Gm-Gg: AZFdTZdthbQmlBl4yG12Kn9BrII8KYwAg156VvjQsI/d40HAvuawIOfnMktZ2h+pHXi
	XPcvJNdgbin18iLEQPe9m1jIyUWe59AxE9lfpf9nyypRkZLoXlU1E1PqElsoHok6qTwKkPgi69J
	AORrFzht6CP2t0YATYPdwO1x00OVY7zAM1MLpmo8Pu9/yCayFYtfyZmljQb7nueSBJF4aWEyCsL
	KdQDQVM2OahNPMIsfdDRNsUp9e/HzRuF7/wBr1mrmaCUuN+6vXKw6xOkhgSdj39lubcdsv7S3G1
	tMmisTkTo9bllHQO/7gOp2v1kuV7KIjHGkplvSCzstxV2o+EvwlFGbNtrnJgh+Gw9zQ4FE6mfZR
	locAM6AlAqzr+kPSyYnDzWLYlxGItmuXLD4AUATQHp3dXW8bFmPU=
X-Received: by 2002:a05:6000:2f89:b0:485:8cc8:1f5f with SMTP id ffacd0b85a97d-4ae0a0b0809mr75577190f8f.42.1796294618781;
        Thu, 03 Dec 2026 02:43:38 -0800 (PST)
X-Received: by 2002:a05:6000:2f89:b0:485:8cc8:1f5f with SMTP id ffacd0b85a97d-4ae0a0b0809mr75577138f8f.42.1796294618245;
        Thu, 03 Dec 2026 02:43:38 -0800 (PST)
Received: from sgarzare-redhat ([94.32.63.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm79791226f8f.56.2026.12.03.02.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:43:36 -0800 (PST)
Date: Thu, 3 Dec 2026 11:43:29 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Krzysztof =?utf-8?Q?Wo=C5=9B?= <krzysztof.wos@gmail.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Bobby Eshleman <bobbyeshleman@meta.com>, 
	Jason Wang <jasowang@redhat.com>, Eugenio =?utf-8?B?UMOpcmV6?= <eperezma@redhat.com>, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] vhost/vsock: wait for RCU grace period before rehashing
 guest_cid
Message-ID: <axFG8LeimFx1Zrk9@sgarzare-redhat>
References: <179627895906.335073.17960904565008606745@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179627895906.335073.17960904565008606745@gmail.com>

On Thu, Dec 03, 2026 at 06:22:39AM +0000, Krzysztof Woś wrote:
>vhost_vsock_set_cid() (drivers/vhost/vsock.c:832-867) updates a struct
>vhost_vsock's guest_cid and re-inserts its embedded struct hlist_node
>hash into the global 256-bucket RCU hash table vhost_vsock_hash
>(DEFINE_READ_MOSTLY_HASHTABLE(vhost_vsock_hash, 8), line 46) by calling
>hash_del_rcu(&vsock->hash) followed immediately by
>hash_add_rcu(vhost_vsock_hash, &vsock->hash, vsock->guest_cid) with no
>intervening synchronize_rcu() grace period.
>
>In addition:
>
>1. No early return when other == vsock: Re-invoking
>   VHOST_VSOCK_SET_GUEST_CID with the device's existing CID falls
>   through to hash_del_rcu() + hash_add_rcu() on the same bucket without
>   a grace period.
>2. Unsynchronized plain accesses to vsock->guest_cid:
>   vhost_vsock_set_cid() performs a plain store (vsock->guest_cid =
>   guest_cid;, line 862) while vhost_vsock_get() (line 81, under
>   rcu_read_lock()) and vhost_vsock_handle_tx_kick() (line 575, under
>   vq->mutex only) perform plain loads without READ_ONCE()/WRITE_ONCE().
>   (By contrast, vsock->ever_started in the same file already uses
>   READ_ONCE() at line 311 and WRITE_ONCE() at line 640.)
>
>Overwriting vsock->hash.next via hash_add_rcu() before active RCU
>readers have exited their read-side critical sections violates the core
>hlist_del_rcu() contract: readers currently positioned on the rehashed
>node are silently redirected into the destination bucket (or back to the
>head of the same bucket). As a result, concurrent lockless lookups for
>unrelated live VMs sharing the same 8-bit hash bucket can falsely return
>NULL—causing dropped packets (-ENODEV), missed cancel_pkt purges,
>erroneous ECONNRESET teardown of healthy VMs' sockets in
>vhost_vsock_reset_orphans(), or repeated/looping traversal within an
>rcu_read_lock() critical section.
>
>Fix summary:
>
>- Return 0 immediately when other == vsock (eliminates redundant
>  same-CID rehash).
>- Serialize per-device CID updates with vsock->dev.mutex.
>- When reassigning an already-hashed vsock (vsock->guest_cid != 0):
>  unlink via hash_del_rcu(), clear vsock->guest_cid to 0 (WRITE_ONCE),
>  release vhost_vsock_mutex, call synchronize_rcu(), re-check
>  vsock_find_cid(guest_cid) and (under vhost_vsock_mutex)
>  vhost_vsock_get(guest_cid, vsock->net) before re-inserting. Clearing
>  vsock->guest_cid to 0 while unlinked ensures that if the re-check
>  loses a race (-EADDRINUSE), vhost_vsock_dev_release() will not
>  double-delete &vsock->hash.
>- Use READ_ONCE()/WRITE_ONCE() for vsock->guest_cid on lockless
>  read/write paths.

1 commit for all of those fixes?

BTW it seems your LLMs are founding the same issue in the last weeks, 
so, please, before posting a patch, can you check if there are patches 
fixing the same issue?

https://lore.kernel.org/netdev/20261129050514.1278990-1-phind.uet@gmail.com/
https://lore.kernel.org/netdev/179602872770.13688.17108715679213800277@126.com/

Please test those patches already posted, and comment on them if you 
think they are not complete.

Stefano
