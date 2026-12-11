Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965435;
	b=4fAyzSv9Y44eBDM89rhnwOLXTnoexIct1vAMnXOXSjakDQzD3qophQWkI34N7uuD1GhI
	 heHpqLR8NK7K/xaSCHfK/oKn5gRll/PhSYW5nGL7y0EHgixU2HEvOP4pBfyuG4chIasLM
	 GvfJnSx59WRSzECxbUBZouhSybPLjjkPCvEJs8KFVLL9aNgDQKaIbqULnnrZDLwf3drlF
	 NnbXh1QUj0wU9X135fIZy+lAe+XW6HL9dapY5LlQ0dO0l4g4B7Fa+Aq8xNK40lpFGbZGk
	 gIG4qdMYkSKY/UPyNcU4RgAXkKkxrDX1Je6Ha1GI+KRJZv7JJA+5O5A/jg1fcbv/16g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=OeAczSuOBR9wDFH2Hzj+4OuvukrhNSSTdsMW7n+vQEo=;
	b=GO97pfk54okUPmsfgsDFFRdEUNQZiG4ZJ7XwOmkPK7XusW5ZvLTkj9tBiZL2HeGNREe1
	 GULAwdwtfUiCDrqKAhqmV2aSfNggZvPQn4nh9OhnWhjbkfGtrl+zfHbF+wEg3aaOVCS6H
	 TGVviWU1doTSBhiukUZ1y+jrMwrK3/1GhnoQq9MLlZkyEZAEUXZASctMJ1S2Jtctc/f9/
	 gPK9WiUISyjQ9mbOz4k6RS3gCVPJIyKCGEyCU3+GY2+DGDhouOPAklGdUInDdQJ29Z/PF
	 LDiSOAzPC9YuQahWaNnqU2K+OdnkZlR98TGH0jXRyKAFHC5ibNjsELs5fsNXLKp/T3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRJr3eZj;
	arc=none smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D806606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 05:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D806606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRJr3eZj
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-99bf7b97f12so209076241.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 21:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796965434; x=1797570234; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OeAczSuOBR9wDFH2Hzj+4OuvukrhNSSTdsMW7n+vQEo=;
        b=kRJr3eZjlZYm1NJ1C/k+1tZbnPkO0llsxVuHV70kIPgKjZkWxrB3q8ll3CRw9IQfie
         ZGBzGJxgpi+A2VooVYedglhzcpLVUK6/hDoHDghgXWFvCdKJ9fjVOW7h5099nXwaOxC1
         GAQPq28v1tQIrq9p6ubo/q+I804M2OAvzGMHAR4eiN7q62Qf4+i+1YfY9NCOCHXh38Fl
         rLCyDVKAvSqYCZCnBdM4av09LVf2RiL16YPhjgGKMlZG2kivuQ9SIRjo8MG4jILUD+qg
         lcDssVoib07KvxRrsR7dd5CKBkQEAtCqLpiDiz2zPM1RHHWItCcHx3hh7SlGwNSsrBdn
         XGhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796965434; x=1797570234;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OeAczSuOBR9wDFH2Hzj+4OuvukrhNSSTdsMW7n+vQEo=;
        b=tSl5lZlwT33Ho/F2vCoAJmdKop5zU/O8gAuD9BfGKYFuSXAISb+lJwjprSoxtZeXlk
         rUJ4xPULlg6frKRGva6Fmvpi5N2Xh6Rl6xE/KuRZVrFvRv6cxsPWbIIuT5KZHrb9WmP9
         fLbWBbPqbemd+nqiLbMeGhqk+2UFqZ0h94hXWnNZ/VfzGM/CTlbv143a1LDuGr57tsVM
         SkBqRnddR9FxeUqgJUOtyJRSOeaB/ujgcjL+lbRdsHRQYjiz9sVV8OXcv3CR6CrhwziL
         KbsmKm4oSxUimDTgfpycRoep+2/t/6a0rqKMyXpDbQ4ww59S+A+FWsR+nQCfgU+mv3Dx
         RUbA==
X-Forwarded-Encrypted: i=1; AL+hErFC+OZvuyrsFHZrLO0eqH88p6VYD8rDd7rPei7RLhNCNVSIb0YIsar9+mUQn5VoYs99INyruTs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmHjzTYwzRoatVl1tWOfyLklVRSo5ToAfBkSc0TP2FrQbzUbbM
	FoD1MfQ54MD9xV7INjWcd4fFVcPzviXGbJ9SFjiFMB/EXObSnJ239G+U
X-Gm-Gg: AZFdTZdePxjSbA/k7CtmCbDjWFdWdVmhOdFVRZda2rBT3c9+NtWFVz7AtW76bE+x8c3
	OQW+BuFvkCzKb/XyBehmFdxGIMWnpVAtmfcdaqSRDM5v254OUHy31c50tKptQFUs8HTYHtT6p+p
	qHFehACFxzr5K6j2pwlXnRLGkqRa+RWz99UPhHWrB65yB3Cy4TG1J1dESrnCLCiWbjxHhV/hLWJ
	FT8uBmo6p4ml9ZtrivTnOZvNXoZnpskxJYPeDn5MDmnoFLMY1HzwFcDhYZB7TJiJOmiMJl6O4CL
	BbpWni4lpXSHU4HxbycaDeDcLOnd1XaAlhamgRUqptU2rfr+ZMQU4VFTRwfm1G7jYws9zn6W9WS
	3pqOo+ikQ/SLIme76Tp1OWDEO0z7bbobGE0asubvLI5n4K7yRSmXm2Q/qhRxouYMH1Bf+7LaL76
	S0Q1aJIba4csDSoGWA3EIiUmebsMpsTcBMVwhym3LnPlql+7hYcwUwE3gLZBn0wr+peDRx3f8fM
	152mAzLcCIT0Lrr3cU7XfGfI3vTAdggNRSnjPZjVb+KT/JdNjctbvcX5LfKPbUhzOuOM69o4kMp
	mqLUxrxGYbWYI9QwcizDryaeoJpp3u3qgfJYvmBoaHh6pvU/A3VIlN1uVnMIOGqXMOS1w0/GuP9
	4I+6ryXHhaqQCFLyPRk/w5rRL5q6IISz7vg==
X-Received: by 2002:a05:6123:4203:20b0:5f0:34b0:a7b7 with SMTP id 71dfb90a1353d-5f069e7fd5cmr276225e0c.1.1796965434245;
        Thu, 10 Dec 2026 21:03:54 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f06aa638bcsm231323e0c.12.2026.12.10.21.03.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:03:53 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 21:03:52 -0800
Message-Id: <DNHN2Z755OUN.2QULFUXG20N3C@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Stefan Hajnoczi" <stefanha@redhat.com>, "Stjepan Poljak"
 <stjepan.poljak@gmail.com>
Cc: "Stefano Garzarella" <sgarzare@redhat.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa"
 <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "John Fastabend"
 <john.fastabend@gmail.com>, "Bobby Eshleman" <bobbyeshleman@meta.com>,
 "Michael S. Tsirkin" <mst@redhat.com>, "Joel Fernandes"
 <joelagnelf@nvidia.com>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Simon Horman" <horms@kernel.org>,
 <bpf@vger.kernel.org>, <netdev@vger.kernel.org>,
 <virtualization@lists.linux.dev>, <kvm@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [RFC PATCH 0/2] vsock: Let the host load BPF programs into the
 guest
In-Reply-To: <20261210213738.GC401640@shajnocz.csb>
References: <20261210185254.555018-1-stjepan.poljak@gmail.com> <20261210213738.GC401640@shajnocz.csb>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 10, 2026 at 01:37 PM Stefan Hajnoczi <stefanha@redhat.com> wrote:
>> Why not an agent, then? It needs no kernel change, but needs a working
>> guest userspace, starts only after init, can be killed, and copies
>> every event out. Nor is the guest's userspace always the host's to
>> change, as Joel Fernandes noted for Android guests [6]. Here the guest
>> kernel cooperates once, by building the loader in.
>
> Someone who can use this feature has a great deal of knowledge and
> control over the guest. I think this should be done in guest userspace.

Agree. We're not going to expose kern_sys_bpf() to the host.

No need for map_get_pages either.
Andrea is working on sharing arena pages between host and guest:
https://lore.kernel.org/bpf/20261205100518.687948-1-arighi@nvidia.com/
With that the prog can write events into pages that the VMM maps.
The agent only loads the prog. It doesn't have to copy events.
