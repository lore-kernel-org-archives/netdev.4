Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037917;
	b=MXVfqWhvrqbjfqhW526AzgzKrkXQBOqJOS5uMV5ey9+NOGD96eIvl7Q+iMP+++A82L5u
	 M9d0OJ5Qce6PzKMIbjsPdhZsehg3PqXlgJFZRqY9YDx9Zg97ROqGfsWuOuKNhGY+g373A
	 nvH+53IXIwia6bZTmopITjiioSeRLlYPy0IDKbD6WzraeVOwkheqpXCsRDRMTqOuS1rbU
	 KgeQUaPng/rx3r6uE9E4xHC0LMTkZVGRUxcVbBOh/TkPaJJ50IQpr77dsz8+lKqq9CoUE
	 Qi9PtEXiLizMvvq24V7IAiD0+BF/kFdHaIoHPUlejHOEgzQ87hztMsn+ekPg8a8H56w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nbbF3d4BQRNq2wSTNodauCLQKAPlHdMVKiybsA6DLe8=;
	b=2ZQWaLkC7qHMsAFjhi9JeQaPe3YftRGJzI41Zg/HM+GfXaJ8IJCkEB9xq5coUu4kZYnZ
	 QHwN8nWLe/Z0yXyy+Ex8lHL0DgALHE8w+FfrrBu+enYk36Vs7JiA83YCWQ+0GIn6KsxFC
	 XDjJzWjRqaguWiQkM6OJhj9WEfeHTTa+jLUEI0FGsJY9CHfeiX0xrQlOdpWN42tgUJ/4H
	 HWRvd0Uqz42Ypvv2+s9Cp4mg501LbGP/+keKMTt1bk6wh6wokzPBwTBsIsOmTGkfgGoYx
	 nH2QTPOiqdoHz5q9EHjhSaYa3VqO48vFGGqghOTrU2srZU/Bdr7nzVRmWKS44Zn4Nmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tuqNYbQB;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4230C606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 01:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4230C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tuqNYbQB
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso805971a91.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 17:11:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797037916; x=1797642716; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nbbF3d4BQRNq2wSTNodauCLQKAPlHdMVKiybsA6DLe8=;
        b=tuqNYbQBRpsaT/5W7kt4hy/1127LzV4ESo/YTx8t3A7h4ba3Oym8IUWTGyElMJB/DM
         9B458uiK+iefMa0gfhg5xEk/LWMuy8Ky0g25Kc2cK28CBiMyObRRSNEa13wZlU3MWZ9s
         mxc0GccfoqYKCtAVZLdpFzSkfquO73SyFT8lTvh2qC4KFG5XMnPO7/euY+NZZ8mWjqR1
         1M69PArCTQr2AvLGXWfMqSOc/fDpzfYIgqRnysRLpmiqOPP/g/shTCqnum87OYOC8SyG
         F0iI4JHzdvPMTNNB1i2A+JmS5dWLK6YX9c+qUA5sePXtnxO9VgyXKQ5gup7P2cJUohSx
         kWqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037916; x=1797642716;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nbbF3d4BQRNq2wSTNodauCLQKAPlHdMVKiybsA6DLe8=;
        b=HLK3pi4/gGuVMQ4SMcExE5Ny+54XwFTrembkTS2Nfvhsv5pE1T3r7CecLv7WTg85S5
         P79QnfIssWJ6uG2nMsE/XON/bQ0CGw3LpM3xx5chIelgmum5iN/1gaSIG4rcbNZT31JZ
         79NV1wDrUMCEh11ukj4qBeQJfhXvXX3XJ1v2Kq9KqT5v310IlW0Kgj45ppmi/Xxh9TTW
         JJiCepExrNBCCgAi8MPTeg/bxMZlfZkZY6tIsjbfBquD0nKU123VyiFZvGQKSPaS9E3t
         hXtPs7oY5T8rtJuLN3kq5dKuMlgiD+QGwGk0WIJIklB8oXuFnUHIlgn8ILZyAq9SyF14
         DMng==
X-Gm-Message-State: AB4q+uEuWJitYyIkRRU8yLkOtmAFtVvAizgj8H7c4TJ2tjiSxF2pJ4Fd
	TczFksRclG7kjNpZbrNtyoGihRBLp0KAsrqods5Qqr8fb07jVPUO9dPI+odfeIXbwlTQHB2FivY
	D//0ZJsA=
X-Gm-Gg: AZFdTZdSTUE6t/fcqS2Pc1Rn4e3SAY/l/xPmbnpdwDQIo0HWmF35G1tj+n+6lLDu8Z8
	F126tcTy3x6mT4GnrMyVZG1TPsoGS4K48yHcZwyUxUy7Ce2xzbKsrSGlhTdrGajuFdCRW/ndGK0
	w5llO268vRL6hVHwnTVwr7hkJasi16Ybt4fH1t3OgcWWc2t61q1iIw1547RMhG8ZTRXvtQ3Hc6O
	FkPVm3ZZwG1GTDGXMpapDBgMe49lY8zP5c5SZncuFBlL4LpCbebRSmRPWLagkQcV6WF4eDj470O
	58M8jFsNvY+wUEL3l87Ys/gvPOAw7NNC0c/WMbI0CBQV/B0rwH3CxRbTZ4oVQbf6mISIRdF2OH/
	3OoOuCeOd3D5MyYn25XBpk3XTHV8OXHl+F2mS7VgRu5HNoaQpYa6MEHg1rw3JEsUxRmLIrZ+iiK
	VddFCWn6lfu07AYrbmW6xla1DaKghPJf4xTzdYS/GJ5sDvycitUg5+Q9ZtXq9x97HEROTBatZd4
	5bgAcTXRqndetRrIftYZHh6oMQJxejPsXfr+9VFk8wy7rowr1/0HUAc0izPhGXgpHbnPgW6NyIU
	xh+jjN9AyZzm1mqIXhLB+ek4uGeiOOuSdky1/EoMehgNk1NyI7yj+ujLzuQJtVTCSR4V/Zk=
X-Received: by 2002:a17:90b:380b:b0:3b0:9fbf:894c with SMTP id 98e67ed59e1d1-3b8ba810f2dmr3440170a91.17.1797037916565;
        Fri, 11 Dec 2026 17:11:56 -0800 (PST)
Received: from phoenix.local (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05aa35sm5774844a91.8.2026.12.11.17.11.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:11:56 -0800 (PST)
Date: Fri, 11 Dec 2026 17:11:54 -0800
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org, Dave Seddon <dave.seddon.ca@gmail.com>
Subject: Re: [PATCH iproute2 1/2] tc: fix double free in class show -g in
 batch mode
Message-ID: <20261211171154.560575fe@phoenix.local>
In-Reply-To: <20261212005740.3486712-1-stephen@networkplumber.org>
References: <20261212005740.3486712-1-stephen@networkplumber.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 11 Dec 2026 16:57:39 -0800
Stephen Hemminger <stephen@networkplumber.org> wrote:

> From: Dave Seddon <dave.seddon.ca@gmail.com>
> 
> graph_cls_show() frees each node but leaves it on its list, so the next
> class show in the batch frees it again. Unlink the node first.
> 
>   ip link add d1 type dummy
>   tc qdisc add dev d1 root handle 1: htb
>   tc class add dev d1 parent 1: classid 1:1 htb rate 1mbit
>   printf 'class show dev d1\nclass show dev d1\n' > b.txt
>   tc -g -batch b.txt
>   free(): double free detected in tcache 2
> 
> Fixes: d954b34a1f8d ("tc class: Show classes as ASCII graph")
> Signed-off-by: Dave Seddon <dave.seddon.ca@gmail.com>

NVM
Bad git send-email from wrong place in tree
