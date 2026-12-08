Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796705859;
	b=P+PciI2kpfQRH9cEsvAb7NAphmdX4Nndpm2eLFx5dLjMSpuj22Ru3Oon5PCyEw973pfy
	 GF6wVldwxspaOWA/r8z8IpMZuTWSRAS3l5K83h+4NobEmTHh/JvqhyFVJO/8Pi1/Qhy4u
	 mVzJwpxbubEYWQ82/1r9a202gD7SJZzLlVy2FCF5FnEiM8BufI/GYD7JQcbqE5PBonOmk
	 7SdMoxxf6cVNGHA+zCK0oNN4mK7M6HqCakzMVKZ1wNAIrLchhq8qTBQyqdCnaS1ajMsmR
	 gDTPGS/gOqo9KuM5Vk6ues56Md9bi64rf41ukjYGxlRIoJB9Olygjp0YMFPrZfhDnJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CQxKEEJnmF/9aR0vLUcsKnzIUUrW5Et5Xduz+OJdzrk=;
	b=Puo5X5algzUO1XEK7IMfXbKNoQPNk67fLzzqJTXEpkZio78CM5SyTBobyCVGfRlRqhqQ
	 3sgY52p/dC+H2ONazApqWgnb76osToj3QU4KzzBIqAzklx1cKshOWL4J+HSDQxrYMcmHc
	 u5TpNPDNtkg984lNrptnDnf+QdHYqIOJFebIrti5pF2zJY+YdsVk62YfKsJ5fEgAYifK6
	 uqWqAQemwtWV1KKi1sv3X2V+CcH7nWQWM+oYKqheJObxvLzH2QQK0YJpQJxTX9SjNU5G+
	 Kp7/wT3cecO8VR67+j3JJw9GFlsmqzXtTO5YAY+4J8ruMPyxsTDKKO3yJmNC/1rT0oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=TmiUPq+u;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6130A606A32D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 04:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6130A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=TmiUPq+u
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so5795942a12.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 20:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796705857; x=1797310657; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CQxKEEJnmF/9aR0vLUcsKnzIUUrW5Et5Xduz+OJdzrk=;
        b=TmiUPq+u2Q0rgZVqdhiuwkUFCn77ym6Rw3cxt9Tod8wCgSp16zS5swHQuXvJILwtx+
         Zuqwnwd5+EY6/TE2QyJzH96MLCoFU94oi2bGHoc+1J4XPy0mlUchGldCgATzksXosFn9
         qel2F8OdZir7gtOBlGeqVgXoqj+uy4wmSXfMQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796705857; x=1797310657;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CQxKEEJnmF/9aR0vLUcsKnzIUUrW5Et5Xduz+OJdzrk=;
        b=2avyCnx3faY6kfBjCy6yINr02OvFyLapYQw5iYthTV1+arNhcpqK1aVZKrs2kYoojL
         vrvAuXm6dmBWqqURbjB42nsB9yugAt9VyJjVBzFaXVbOMqreWvuFl8ufG+/FwM4ettMr
         dGAbaiYs4JUhBTBRQh+cZzPQwjoPwwH6t/OZIYvIb5MlcxmQ97cfIsOOxNeED6ArEUpk
         t0UnPjnuYOufF5doHAUtVjpfEwH78m+Of2OMNrH+FOcbdYwpat44szCO1vtJYVeCv44A
         hfHxepHMIhtcCatbNnZCJGkObusOiNeeBh9rwL39LsIKgfgx7tRmHfr0AqzllvvJsZiy
         VrgQ==
X-Forwarded-Encrypted: i=1; AL+hErHUa473209ddyDwVsWQyLYusvbG2greWr29QDkKaipg37LDPahPOo/JEFDpgSNxAy8BYfrpzW4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJxqka4mpS0P7jU6E9q8pfuKxnqCzqVZQ8+GuvOHhuyPHzJtmI
	9xn+0Jvv/xWFOaP5PvMZtHIsPieyLBRN/9a0hUMcsnqXmXTjq4It6f5PvqfQhTyukjyRZfEd7F0
	ZvJvOVvk=
X-Gm-Gg: AZFdTZcRZEykq6zeu4+UH1/6AKH6OxVFhjubWB4bCf9ufggfsPvCk7UW8m+guBbT8O/
	wIapuC/Ewe9kj5wl4+dZMTO9gKSEobimuw9plHPCDwjZycZA9cmcoRmKVG4IGGJZ6JuzeqtRtQ4
	7wwPwWH58fYXpA85Dwye9r603si1S+un25HSP1xn5mJgHMhoWXSzCEPQekxGdJ6wPawd18VpVeu
	a9Ik8umYIUWkr+34E4+yZYWrtv7cgX+nvhZBX8zfz9TDTFDh4D8pB4y0Dn/m2UC35ynQGXeFRlb
	LCxDtSOZUv3UD4HpMTrX4HjBrHzDSCxoFrvhHD73fIjyMhaqQqacxuYhZJeWsmN/NA1JlFKyW83
	7aHKzAIOC6I7uE1ALhGhcIhsfpvwSH4Lw4piDQ5UWqCIWEz4/+uyxCjceuDk7X3UDXZkXLlfqJ3
	yaUoFme/sf39Mg/3pNtcXeyMjYarATr5TGwZJ1MXC69pqm0LwL2mwBCvMzwMiy7iVjaH8I1MgBK
	2LVOlZy1Jhas9VrGWFnYWRu3dGDDkm9rUI2Ah+Kl+05yhzXcYMDfsDTtfZLP5Wv6RScTs8Gp3mv
	2gCJCUgHfLELxa4I8jjC8XM88Oa08A+haVZcjVi3uYP0Vm06C9FgfXXYvJnsxMcEaGC+mckRB8Q
	s9o8=
X-Received: by 2002:a05:6402:1f01:b0:6ba:7bee:e100 with SMTP id 4fb4d7f45d1cf-6bcc1f3094amr6801907a12.36.1796705856688;
        Mon, 07 Dec 2026 20:57:36 -0800 (PST)
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com. [209.85.208.44])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfe3e78sm3361682a12.19.2026.12.07.20.57.36
        for <netdev@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 20:57:36 -0800 (PST)
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so5795920a12.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 20:57:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFh+SecORBeeV4BDronUvBwe+fUgnL/BwBDJwPCE2B84ku7ISaNcTf+HwiDkqeSHftR7fRs9hI=@vger.kernel.org
X-Received: by 2002:a05:6402:1f87:b0:6b1:b97b:745 with SMTP id
 4fb4d7f45d1cf-6bcc1d1ef26mr7027254a12.29.1796705856073; Mon, 07 Dec 2026
 20:57:36 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207205900.4033348-1-alexei.starovoitov@gmail.com>
 <20261207205900.4033348-8-alexei.starovoitov@gmail.com> <CAHk-=wjhFNqv9CYa8FVhsZeQ5MHysk9Far4ONPK-YQ_cWZfWzA@mail.gmail.com>
 <DNETWU894459.MXG4RIXG1QAN@gmail.com>
In-Reply-To: <DNETWU894459.MXG4RIXG1QAN@gmail.com>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 7 Dec 2026 20:57:19 -0800
X-Gmail-Original-Message-ID: <CAHk-=wh6e+2wqiuvnQc2zO23dBJk=qkKptvN+nBeQrSYfEOObg@mail.gmail.com>
X-Gm-Features: Aa3M54qHCknD0IAhLKvCsop9ibeLIa5MmHJB_l3C54XIWww7l7-0jYlLyDGNmXc
Message-ID: <CAHk-=wh6e+2wqiuvnQc2zO23dBJk=qkKptvN+nBeQrSYfEOObg@mail.gmail.com>
Subject: Re: [PATCH bpf-next 07/12] net: bpf_nic: Add a driver for igb
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bpf@vger.kernel.org, netdev@vger.kernel.org, linux-pci@vger.kernel.org, 
	iommu@lists.linux.dev, gregkh@linuxfoundation.org, kuba@kernel.org, 
	bhelgaas@google.com, robin.murphy@arm.com, saeedm@nvidia.com, 
	leonro@nvidia.com, tariqt@nvidia.com, mbloch@nvidia.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 7 Dec 2026 at 13:47, Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> As a stopgap we can add a macro like [..]

Ahh, ok, so it's kind of similar to the system call interface issues,
and that macro you (don't really) suggest would be kind of similar to
the (even more disgusting) SYSCALL_xyz wrapper games we play.

But:

> Now BPF has support for 6+ arguments. So both bpf trampoline and
> struct_ops can be redesigned to pass arguments in a natural way.
> Then the prog will be a normal C function without macros and casts:
>
>   SEC("struct_ops")
>   int igb_poll(struct bpf_nic *nic, struct bpf_nic_poll *poll)
>
> This might improve performance too, since copy to stack
> will be gone and the cost of bpf trampoline and calling from
> kernel into bpf via struct-ops will be lower.

Yeah, at least for bpf it sounds like you should be able to walk away
from that horror. That would be nice.

For the system call tables, we kind of can't.

With compat layers and things like various other odd architecture
issues (sign extension rules by ABI not necessarilyl honored by user
space, odd register pairing rules for 64-bit arguments on 32-bit
targets etc etc) the system call side pretty much is what it is.

Thanks for looking into it,

             Linus
