Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798512320;
	b=VJc3GIpB9UVd2ChBs6qsS73GUKFdU+S+gyGlaSAkAJyUgocZNrPhONYEb6mXEWUyyElS
	 GYIqwiEes/aeoXt9wie4BT7+cflYi8Lh/pLZY0ddzYwYZfLZqeKX7EOrLJe7/g+B+MX5H
	 3yPWi+PUqxky7yzuo0MTKcYKA64Upb8bwfWyYpkvCU92Zro9Y6sQR+QzmWjiZ1Pd+Mbbi
	 nNdos878iXdKO840ajRTWOINXBY5PSjAEAH2WQ42CMNq7ixcnJuxNmDMjGBpyeh26Rcm3
	 Kd5U7YAI0yd8XegF3gVZ4FDLu/SwVkm+FmFSi0l3Dmd0ehQ15NxeTgGoDczNNIQnctw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=gtCubUFGxF7owVi9W0dvLJ/6L+XaiNwYXXbucBMvM/E=;
	b=vfI461XYVN+wuLJm0D9yKdQwJ3tcb1vhud2D4XdweVkK/lBf6sKPp4AkUqEW0yfa17Wv
	 hLb+EwKfafVrXVgScpBxWV2EeTs4LVg/s+fq5b93HnhzAWyJfRjZfe0rGkFnpYvIFTsk+
	 0l6YhUVgfs7g/+FkuPI9GRw/kcqNd12tArX8IWTaRBZoBwiXr6K7Loi+xlzcoqq/L+w6B
	 x1cAIQfEJuF3Q2QJ80736GAlBPPYscztvXADVzh6+eaol3y3S8zc7ggOP3M359/SC3MhV
	 9CYaCPR53WsAbAF81DuJgfydO14AhPjwGp5u16GXgwCmk+NoF5olMr2L+GPtDYjxWVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=WGFJCm6M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98CFA606A683
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 02:45:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98CFA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=WGFJCm6M
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5f1c65634c3so2062060e0c.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 18:45:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798512318; cv=none;
        d=google.com; s=arc-20260327;
        b=AWaW7oHNHscqTAll9vkETw4EKxerT+HNY1kjfAuSWKsrmuTpeSuzPQNC5odOPWBFTJ
         lyhHWI/7Rq6nhsD6SKI/cA33TdCGpkp77hfmERA4JsQ+7SgwB+Stguo6kqtQN3QOhQ4J
         rNY4md2yenUqpwQHjhOufAH8Qp7B1PSvyEOPGtd8VyZdLriwfvYuHHDCFg1EFM9mxaT0
         olVX3c76V/G1KiwO8gRNy5brV6uowIejRnCs6qu5TcXCVUmGh5G5BMp6hz7mmrsbLqCU
         7oGJmBiyg/+Tfnxu6dF6oTKqgOQQEEJLE9JAKySyq4CBwipxvaj2sdA9Km7SiHLkgSRt
         F/3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=gtCubUFGxF7owVi9W0dvLJ/6L+XaiNwYXXbucBMvM/E=;
        fh=KSAsbENA1UUY8QTkRzMEhhBiCD4WRLcxYJ5pwC4eAg8=;
        b=JHgDTPDkX+hQT63z9hJKKbK/OX84GZ+O2DHwkHj7H+wuqKAS1MhJwrstH6++456G0w
         25BwjWszbDZCcoXOIV1wYgjAFpaFlU6N6bUxRbh1NRC/0RdEC3wrm0b2exl07rapbAbh
         TdmEhwj0up6sF5g+NOxu63Qqmroz+ji7hXzqTaHUgifiXIzisqgbGRlqaD2rJDD6h6mj
         +7SOIcT54AzY9YoJrPMowXfjyAuYQUOveSebm8ImGKiE/dtjCdZgqzvEJ6Pby5iJ+ATM
         80RECnLGMtc2jTBJ9eDd2oJq+7uZyu7hfrqJqLLEwbnZEqrZ3KWEran5s0WJ5iN4H5pR
         i5oA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1798512318; x=1799117118; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gtCubUFGxF7owVi9W0dvLJ/6L+XaiNwYXXbucBMvM/E=;
        b=WGFJCm6MDoTYOPv2p88eH1wJ5H+CqSpASeNFZ30CUowZA91cH0dt1GnNHNMvKqXnMi
         4ZDWOdArpHTOidz1X7Mi6OX2/JO4qkzNhTqBMMfNbY0vaBni2tE1ObQ/JGRAhvEwPjfE
         JlDkaC5MuOCNIrZTy40UqS8Xx7+bssdvYef/A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798512318; x=1799117118;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gtCubUFGxF7owVi9W0dvLJ/6L+XaiNwYXXbucBMvM/E=;
        b=MlV0hMgd0LlSGSRNIhRZXdEw8zWfBarfJ6yPBbo/6zG0VUmCcY3rehKOjI00hQQ7q8
         D8mA9syNtHRPOrnZTVXw1AZbnXRr7I51OK1VZcqBzZKFFWxN8EgsyIC9qUjMfUEE0Efw
         J3Pl61/7OmXYiBZeDDEONSQZj8KH2Rs73YT8KbxV1syYG4M6nSVRp1EEBOK4VTzrEHPR
         dgQbqzY7yqb/sqXbc9/TOq3zv1hhcSmKqeMWkU2SAXODbC8IwGTy4e/VYJe2tgjSgK+z
         78c664guLZV5JnF5231c7KJQd/Aw9F3kroLYhRMK+XWXjzUVFQvoHEYEs5vNKhmaBvv+
         56Jg==
X-Forwarded-Encrypted: i=1; AL+hErGiflv+/sW+Sy1l7Eokvg+eehoqdMihMJ0B495NI399hi2F6D0XCEwgj569sUWZKOdMPTKYEFg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEutNQiAhgeKDPqGIluXW0U7SMSROW7bQZib6CLo8ijHD85kt+p
	T+DYgBjxf9waS+Y2E2ivlvk/5ZO7UxlFXwhMqrp34T/txIphWXFooHRYxHActZ14GlR5K/H2w8s
	jwB/QUbw9qYaDVRmGOPSX1P0b4JkY9BAFybtrHH7puw==
X-Gm-Gg: AZFdTZfKZoejBgEBtxBvPYswkwp9A1NUkAX8AvTVIV6jLW2DPy+alWnPFW94PjfY6DU
	ApkH77/NdrTd1W9rF50Co3ieh7GnQ/MfNUAguvXQgmZxJ1OS61rV+U/hc1VOOOOyD4NK9hp0Khi
	XBYSh3zjdIA0Jj5v5YyJg4qWX2PtAy+oN3/2TUxMsJlHUSmFL9rAMBVO7ERXVEdrSK/5dpsTlr2
	c2VVipMuRxrlJQCGmZAYH2VSjd+iYoqTDCS6FQLM/k8Cg+PvI/Mw4KJof1IbScNkJFM+MkRmmgf
	MhrOHosZAVUIRVYmo6fTTP0hTmx3Jt6g/BhtUT+T3/CoBGg8QL7a71N5v7VFHJQzYqjg1L6UAPE
	LAkw0NOarcK2j8Qjv1u2rlacE4f7UeP5DuO0DX6D1eAVnW+IjpaffeqFuzINSmMb0frshgRjVsY
	Cj0yYg6kc4rFYcsY/8VZKoikhlRYPAv3SphCe5MPVM/LogKY73CFFnAyIL3kx0HrePCPKeHSgFi
	2dM7jepCg7ulTz7k2pnCVvTRColZAVaR5bYHGXMrA0EA56yV/XWV18TEg==
X-Received: by 2002:a05:6102:370a:b0:7db:b809:81f4 with SMTP id
 ada2fe7eead31-7ddc003e9a6mr4974738137.25.1798512317868; Mon, 28 Dec 2026
 18:45:17 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 02:45:17 +0000
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 21:45:04 -0500
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 29 Dec 2026 02:44:46 +0000
In-Reply-To: <20261228173900.234401cc@kernel.org>
References: <20261217-tls-close-nowait-v6-1-d07151fc657c@certik.com> <20261228173900.234401cc@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Tue, 29 Dec 2026 02:45:17 +0000
X-Gm-Features: Aa3M54p080TtMNiWuaTemynGO5iPiLgTe0WO6hOCF-aO0aK3rpllefuczkTO470
Message-ID: <CAFaZ9epcXSqpcbDvB2tp_19nzKvpWVa0wnksaLNm=Y9DGKhgkg@mail.gmail.com>
Subject: Re: [PATCH net v6] tls: avoid blocking sends from workqueue context
To: kuba@kernel.org
Cc: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>, netdev@vger.kernel.org, 
	John Fastabend <john.fastabend@gmail.com>, Sabrina Dubroca <sd@queasysnail.net>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Vakul Garg <vakul.garg@nxp.com>, Jiayuan Chen <jiayuan.chen@linux.dev>, 
	syzbot+ca1345cca66556f3d79b@syzkaller.appspotmail.com, 
	Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>
Content-Type: text/plain; charset="UTF-8"

On Mon, 28 Dec 2026 17:39:00 -0800 Jakub Kicinski wrote:
> Regarding the change itself is seems like a lot of complexity to address
> a harmless syzbot hung task report. I don't think it's worth it.

Fair enough, I'll drop this one.

Sorry about the commit message, it buried the problem under the details.
I'll keep them to the problem and the fix from now on.

Thanks,
Dickson
