Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137031;
	b=AiY62P072xMQIhAv60Yi2dPgZGoAsh/1Ocus9MmQlt/XHkpo9mrzVUMSiwrPsKulMn1D
	 LYrdwj2bjGfAakRh2p46a2TGvfuzHdrsUrXW7+okB3csRLTJMNByliaCAYSibLTUS1Y3r
	 wyXv7scFH9x3M150H+mM4/tQ0fXo4i/g3I7VIOBY/C8yZLTYud0/AqjNlCbwlii7rUNuC
	 o8boz1anGHn8a3RwhBok4XTOKkK9/AjUKyog6z5iob5E3UPU+b4K53gP+h23mJwD6InOZ
	 DEhcgcq4ETrvde+GwclyfZIrLEdmgTGRbgtt/3s9qdlLw/b1LqlVJ/xHKH1TuZS+Nzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137031;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=MaZS7WybMW7W0ZwBqeGAPD1oS8DSSeNP8Urn9tWB5Ts=;
	b=C/bakIdc1jZygAMJEbmt7+4MQkbcCTGXzZah56TPEvmZ1PHASUbYi64MUuYJyfB9XAkx
	 2G50A3DiBEBIx8YBB+0Y8VU3RhaJAqmdlz4sa/N9lFu2SsGPS6yfnTA0//PQmfeu2fhxp
	 4N5lMztxmdfh4+ZYmvRSViSuR+EwOtuD6y+Iapf3ALEBnbuFJOvarQbsUNsM94hVawrb5
	 5fdmcr+6urSCAxsFLwpEI91kA4ten91zzAGmr7+YpmNrg9m2qkPV/CVJSCz5pDoNHIBxZ
	 wUB6KjGHdYH0vUsfda5bJnPuaN0OBEjFYwJ6yIFtoqNO840b1obLC6PHp3bbBrJ8V5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U3xIJ1qn;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VJDFFMC8;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E2D1606A335
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 14:57:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E2D1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=U3xIJ1qn;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=VJDFFMC8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796137029;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MaZS7WybMW7W0ZwBqeGAPD1oS8DSSeNP8Urn9tWB5Ts=;
	b=U3xIJ1qnuRKRD8RP7WBo/LmiCfGYbj+Rp7zP5hx4qJBdfobGH4mnC67/ZIF4HL1XeVl+xV
	wp2npXYa7zSjSjx9qwZUehH7xfHGmevZoIyOwQsDvKtgJjv7+DEIhse65qcqB4b592pBh3
	NSouRwP4NtsS+d/N9VktmZoNm7eV1rI=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-361-323bdDzRMMG9hy1J9LnK0g-1; Tue, 1 Dec 2026 14:57:07 +0000
X-MC-Unique: 323bdDzRMMG9hy1J9LnK0g-1
X-Mimecast-MFC-AGG-ID: 323bdDzRMMG9hy1J9LnK0g_1796137026
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4a68703d177so5860617f8f.2
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 06:57:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796137026; x=1796741826; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MaZS7WybMW7W0ZwBqeGAPD1oS8DSSeNP8Urn9tWB5Ts=;
        b=VJDFFMC80PUeEz+X0WxtHJtzXftmWmutywtDy0BnYnRWkALPutaz8RD8v9sfcvLu9g
         DY0M3LHhDqgiLDRhjaQeygu/YuVaNkwQ3I29RZW7L97qkMPs7DFvPspfEohkTXNoQwxQ
         k3vBr3uJqSwbemV8RF61IFYCwliacGt4UQ3Q0mQAaUSZBwnarQNCUsL+GAVUcVk0YvYo
         JxYYxIp2XDoXdB3UDfHAnxn+E1e/HIUHVIQ/10g2woxLJ0ywOdE8PZGdm2enOaCAJhMu
         p5jrkv8/mSimbi4emqVcb277t/3+MBIacJTaYRGcdvVZXptCcJCrmBd8XX1f0kHab8gw
         ks+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796137026; x=1796741826;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MaZS7WybMW7W0ZwBqeGAPD1oS8DSSeNP8Urn9tWB5Ts=;
        b=cvv4l6OGGMJ3NdemQW686OFES5qgIzfk96ZDjZ2RlaGw6tpWaMWD59izQqxw6DFUuq
         OXNPqApi3A5PqPtuBM6+smWBXQSZevDfD20GX9dtE7kW3QNa1FpscBbkj03xakVTUecT
         ItMi+51jzNK1YoXMuq02TwwESK4YLDfwjmtrk6JM56IU7B0K34lfIv3n7NhvN7Fb/19F
         4yKSAlJrwM5AIdc1eKjxJbTbS+48EB+u8st1AA9g/bwn6wheLOgZUdlST4qymRpsSvea
         ykURGseo9pPMMsrynREde1VOzVfCUJd1DxPVEv9uIRvdLX90wpOQRrL6FP7JoRf4qvtP
         vbAw==
X-Forwarded-Encrypted: i=1; AL+hErGeCXozPFv9lg/a3LJ7P9IL6WGDQ/hO1XHoEzz5b43jzAZe/wGzXzvIxrT+cpS/E4/O0CjBV3U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9SrygiCUAGtvgJk4v3xh+n28NKUlRWny1cRHWNgPuqTDan/KM/
	QZrqW7BtoyAVkvClL7BIvToxzC1WVOE9XJbr29rhbW5akY5sycWrhLmMCbci+xEjsQ6hsfN5PcL
	dqV1HG9RgUgvJWba2XPB7o0UsK8zvfrsq8gB9ujbGcXybDU14d0vX14Fqmg==
X-Gm-Gg: AZFdTZfYHi3fUm1M+hBvqtrZREgI9tNbZeJfRYJJ2ysWLFCbBFMZILohgur7RWuWeiu
	vzN3i+o0lJg0YF5eCi3ATGi4kuQconpDusY/jT3TzV0iNkjSxt5vh7Ne28t5+fvBaY+TjOzDbz4
	EP+SoQmlDVR3/1dWpDPQesRsfxolK+u91FD4ftzofEGKQg+MNBI5wcfddirZjjY3H9JRLqR1QAy
	N0E4XeXRAZhD04qlFqR6H3T3VEj5TTVZWl1wBt4Mc34bwQ8B1xtUWaGlyBcN3E2MTZJB+tEnidH
	n6/g5+vtferqQM5B/JW0bY8JP6kWZmg8wmdpQBhcotB3taAs15MGAS9lRvVIHFFh8R+hdo+fnCH
	wnO6JOafQ9N2EyTfwAPmDGabrGVAqj1eugPrxrSnonjGgB9jpiDe6kiQ7xsHb8ALAewGAdoC9/w
	By/3zDFGSWxBHg/w==
X-Received: by 2002:a05:6000:27c1:b0:4a5:26ff:13d0 with SMTP id ffacd0b85a97d-4abb0f3b5bdmr47379463f8f.14.1796137026094;
        Tue, 01 Dec 2026 06:57:06 -0800 (PST)
X-Received: by 2002:a05:6000:27c1:b0:4a5:26ff:13d0 with SMTP id ffacd0b85a97d-4abb0f3b5bdmr47379422f8f.14.1796137025567;
        Tue, 01 Dec 2026 06:57:05 -0800 (PST)
Received: from sgarzare-redhat (ip190-139-192-82.pool-bba.aruba.it. [82.192.139.190])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989b3sm71471716f8f.51.2026.12.01.06.57.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:57:04 -0800 (PST)
Date: Tue, 1 Dec 2026 15:56:58 +0100
From: Stefano Garzarella <sgarzare@redhat.com>
To: Bilal Hashim <AeeSec@126.com>
Cc: Stefan Hajnoczi <stefanha@redhat.com>, 
	"Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	Eugenio Perez <eperezma@redhat.com>, kvm@vger.kernel.org, virtualization@lists.linux.dev, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] vhost/vsock: wait for RCU grace period before rehashing
 CID
Message-ID: <aw7fDHS1lUMOlvb2@sgarzare-redhat>
References: <179602872770.13688.17108715679213800277@126.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <179602872770.13688.17108715679213800277@126.com>

On Mon, Nov 30, 2026 at 04:52:07PM +0800, Bilal Hashim wrote:
>In vhost_vsock_set_cid(), when a vhost_vsock instance already has a CID
>assigned, hash_del_rcu(&vsock->hash) is immediately followed by
>hash_add_rcu(vhost_vsock_hash, &vsock->hash, vsock->guest_cid) without
>waiting for an RCU grace period.
>
>Reusing an hlist_node that was just removed with hash_del_rcu() overwrites
>its next pointer while concurrent RCU readers in vhost_vsock_get()
>(called from vhost_transport_send_pkt(), vhost_transport_cancel_pkt(),
>vhost_vsock_reset_orphans(), etc.) may still be traversing that bucket.
>This can cause RCU readers to:
>- jump to another hash bucket or terminate early, missing unrelated active
>  vhost_vsock instances (for example causing vhost_vsock_reset_orphans()
>  to reset healthy connections or vhost_transport_send_pkt() to return
>  -ENODEV); or
>- loop indefinitely inside an RCU read-side critical section (RCU stall /
>  soft lockup) when two instances in the same bucket are repeatedly
>  rehashed via VHOST_VSOCK_SET_GUEST_CID.
>
>Fix this by returning early when the CID is unchanged, calling
>synchronize_rcu() after hash_del_rcu() before modifying vsock->guest_cid
>and re-inserting into vhost_vsock_hash, and annotating concurrent accesses
>to vsock->guest_cid with WRITE_ONCE()/READ_ONCE().
>
>Found by manual code inspection.

mmm, really, it seems related to https://lore.kernel.org/all/sashiko-outbox-222286@kernel.org/
no?

Also why mixing READ_ONCE/WRITE_ONCE in this patch?

FYI that is fixed by https://lore.kernel.org/all/20261129050514.1278990-1-phind.uet@gmail.com/

Please, sync with Nguyen about how to handle both patches. The best will 
be to have a single series, or just rebase this on top of the other 
patch that I guess is going to be merged.

Stefano

>
>Fixes: 433fc58e6bf2 ("VSOCK: Introduce vhost_vsock.ko")
>Cc: stable@vger.kernel.org
>Signed-off-by: Bilal Hashim <AeeSec@126.com>
>---
> drivers/vhost/vsock.c | 15 +++++++++++----
> 1 file changed, 11 insertions(+), 4 deletions(-)
>
>--- a/drivers/vhost/vsock.c
>+++ b/drivers/vhost/vsock.c
>@@ -78,7 +78,7 @@ static struct vhost_vsock *vhost_vsock_g
>
> 	hash_for_each_possible_rcu(vhost_vsock_hash, vsock, hash, guest_cid,
> 				   lockdep_is_held(&vhost_vsock_mutex)) {
>-		u32 other_cid = vsock->guest_cid;
>+		u32 other_cid = READ_ONCE(vsock->guest_cid);
>
> 		/* Skip instances that have no CID yet */
> 		if (other_cid == 0)
>@@ -572,7 +572,7 @@ static void vhost_vsock_handle_tx_kick(s
> 		hdr = virtio_vsock_hdr(skb);
>
> 		/* Only accept correctly addressed packets */
>-		if (le64_to_cpu(hdr->src_cid) == vsock->guest_cid &&
>+		if (le64_to_cpu(hdr->src_cid) == READ_ONCE(vsock->guest_cid) &&
> 		    le64_to_cpu(hdr->dst_cid) ==
> 		    vhost_transport_get_local_cid())
> 			virtio_transport_recv_pkt(&vhost_transport, skb,
>@@ -856,10 +856,17 @@ static int vhost_vsock_set_cid(struct vh
> 		return -EADDRINUSE;
> 	}
>
>-	if (vsock->guest_cid)
>+	if (vsock->guest_cid == guest_cid) {
>+		mutex_unlock(&vhost_vsock_mutex);
>+		return 0;
>+	}
>+
>+	if (vsock->guest_cid) {
> 		hash_del_rcu(&vsock->hash);
>+		synchronize_rcu();
>+	}
>
>-	vsock->guest_cid = guest_cid;
>+	WRITE_ONCE(vsock->guest_cid, guest_cid);
> 	hash_add_rcu(vhost_vsock_hash, &vsock->hash, vsock->guest_cid);
> 	mutex_unlock(&vhost_vsock_mutex);
>
>
>
