Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797823360;
	b=GrXZ8Hx7JDNiV6rt7/gMym5jQ2CrLj+gJ/vPtOp94y92QWjZ4tAjeXSGuFe4H/gtibin
	 aG+bjvEMBQvuzX4ECKvPqzETNFfDhkUKf1cCWVKquF5ZqOg2/ANyHSmXl/O6fluuEjW/w
	 5Ua0Sk5xc0470b//EIpOfmTjyVFxUG+0B6oOPJGvDSUyq24Eu5JwOrgnfyfcbfai5R8S7
	 Ee2Id1Dp5IZGj9wzzWG1ajohf82///njLOG9RyZxogaGa+eRbRppO4Uf+sg7KuHbEZ/AH
	 ez/78K+jPt3MwN1ZoFuawdyEChN96hZqFvb04rvHgDSqrXkmTKTqN62SzZsEo5RK94g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=+YxWJo2YBXcq9r9pOd3O+1LaDxNz0C1LvmFuwjAb4XI=;
	b=zIFHFfS1C21DTqbC7Cgi8PjOsPoyauxkDIoWCzcDowQxcLedSe82GRk7wCrWFK8bn+Gm
	 p4rIWbxTIOU4a7deI4MoHE/UE2Bz8CTCNH32rePuxRK4e7jq/6zlEGiS58Y5HNFiIYzef
	 nByC79ovAmsjxwaIeLVmlZkLKJ+DqRBsL3hs4ousXHh+WGOonyWgJbWkHI4W+IkGZbyJj
	 b8G46ahInhhNOZP2EZkFKjY4TgZjtavX9NfstnIxobglwLnuX0C06T9bVghTNl65c/7ul
	 bE8c0cW7De0Xo45A1yj8aySs8hCL1jPbK7bwVUGagQYsBHURj1Rsy1mTxN7rlLHdRcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t6Dsa9LU;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93509606A336
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 03:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93509606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t6Dsa9LU
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so1630631a91.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 19:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797823360; x=1798428160; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+YxWJo2YBXcq9r9pOd3O+1LaDxNz0C1LvmFuwjAb4XI=;
        b=t6Dsa9LUk3nQa7fHxdUfEcp207sosEGkKi/tmLmfCDE3STz0EUh/DhpVoD+TaE4qV9
         HTx8t6//H/30fx0jqCLVuNCfD5VC8p6lHdm8Knov1rYgOPONVPkyYkeis9qSCTMtx6RU
         9/ZGkN/PreN7R3EDT4vUbdSZdKhgVsAiTT/+AYf/yvv29b8NsesIT4N4IsOKRDAdb0n2
         vlBu9hHeDsV9IOAo5gCmnFSeZfFHGAdRcIP+coWFhM0uFA8J1OVv99M7O/cVE5qpHAa7
         HDkFAVExFyKEQNerwINSHA7KTtiM1UkuhuXC78ceuZEj1XflQ0yrFhFtzalA+dN2GKZ+
         RV8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797823360; x=1798428160;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+YxWJo2YBXcq9r9pOd3O+1LaDxNz0C1LvmFuwjAb4XI=;
        b=sqD0Fs4uLPcktWZ30D71iS/Ic2PrK1jvsUPhCMYphpNzK20OgjK13dRBK3t1HkmFLY
         aTtDceovCnsfCT1llFIMCTjl8dpMz7tEx3ImhvYmAfdFVRiFkwh35fAlySW1epNAgOw6
         34yqJWzn1O7Z9NROOuOYKnCP3PJvs9X37HgyDUzco4ddfb1HGk8u7wRJgfpY1CHgcTAS
         DTrGuR4aD9S8QullujWYsSCMMxq+m+bazX6AeNJYME8+fFP0US28LKhDwiWRYpl3Y/3o
         ZfcerUtO5n5pB3FV6wTWxG1OxCVIFuBQ1qPCd/6p0G1mO3aAPBoKIB+IvNuKK7nHJFEh
         nZ5A==
X-Forwarded-Encrypted: i=1; AL+hErG8LsCRZ8kTtzFRSqrAPvt+dEmyuX9qNFqr4cuS/TPakZi5pk9Qz73dZ/7VBiv0BJG+1MiQkhE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7b1BVnfR9+osPt2TuiYHHg3jZ+2gm7f041vxEpPw/BtNm1SJ7
	g+3U25NJHdI37QO0W7SrbE/Q5YmatcUvBTafSyJArUS4qL4JaK37G5ez
X-Gm-Gg: AZFdTZfO6maxy4s0B3SlIs956nzDZ3LgIaNGbjrVOOGww1EmWgVm/l2RoF8hsIW7687
	PZegm4akLLU/GL3X3W7HmwnKkOFgmjKB16jjNECBLRhY6dfDNr3dlOrOz8uZHx3NpiNRrn/M+N4
	SrWkTqM91mn3tflCpTPBsG2qReHFU7XaCIPsZl/hx9PkE2tlclxKg7dhq/Ml/7wSCwpnvNhFsym
	kKm1/WzpzH/CDuw51wohx2nfc3hIhhHfLJujvnJAznoggfc8O4tKNDUxcsSHu3nyMV4rAp4bynl
	1wAfrTzVVA4uTaqN+IhEtSGYRo6DX+Dv4jsbEqJnLQaYx7YN0qoBUoZxMroehmpp3ZE7urNcQXB
	ujS7nWJp44AYt/YcvNlhmVOkytGAf/e+jw6Thw24c/htNWlFDaINIqueTGoIBi9FS/64i8XDGw+
	NZw5qw/OKUhBg2+2luH2hetmeRDzQalz/scVs2dCLA2O5XYCZe6G1QyiYLalaMhDQSSdEnowpCW
	5JY9jcBik4CY1Se1I3E61xM4Hod6Y/f2wvFtn0H0Ed+o19U6ZEFT91SxeW7WuEVIt1T7vxrQvGC
	tcsvPYzh1CFjkNi80u8at3MPwYTZBUvGgNj6bsLUNN9btI+nUE1BFga35wgsDG7A8CWEJv+WDa6
	CdwECF+A/J4oGLchDlU1wzTvntwxq5KBVXUJlJHVQrAuhew==
X-Received: by 2002:a17:90b:530c:b0:3b3:b0f4:1bf5 with SMTP id 98e67ed59e1d1-3b9b4058b0dmr3796020a91.25.1797823359862;
        Sun, 20 Dec 2026 19:22:39 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm3661329a91.1.2026.12.20.19.22.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:22:39 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: Michael S. Tsirkin <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
 Eugenio Perez <eperezma@redhat.com>, kvm@vger.kernel.org,
 virtualization@lists.linux.dev, netdev@vger.kernel.org
Subject:
 Re: [PATCH] vhost/net: drop the second grace period from vhost_net_release()
In-Reply-To: <20261220-feat-vhost-net-release-gp-v1-1-a9609d0983d8@linux.dev>
References: <20261220-feat-vhost-net-release-gp-v1-1-a9609d0983d8@linux.dev>
Date: Mon, 21 Dec 2026 11:22:31 +0800
Message-ID: <179782335112.43049.1273559409760489423@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Qiliang,

Thanks for investigating the teardown overhead and sharing the
benchmark results.

Reusing the grace period in vhost_dev_cleanup() looks reasonable and
appears to preserve the synchronization guarantee introduced by
803b45f83129.

It would be helpful to explicitly mention that vhost-net initializes
the device with use_worker=true, which ensures that the synchronous
worker cleanup provides the required grace period.

Have you also verified the existing teardown regression tests with
zerocopy TX enabled under KASAN, in addition to the close latency
measurements?

Thanks,
Yaohan
