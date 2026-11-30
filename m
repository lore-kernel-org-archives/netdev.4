Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035050;
	b=Yv1/nuip5ZB/HuT+JLjk0vSUt4bqVX3nDHWN0Zizgbu0uWttptUf8lzeaeDYntI8Lc1o
	 nijbc/OeDKH7mlJMRYTOWPiL6uMC8z0amrmSWDRxDjxXmu+eNL+/MLrfJiKnbijF7YN4o
	 WZBgzKbiTel5D2pY2Zh5Sg5pnq0LEJBEC4Pq1UMwoJjlQvyJghuP/MijVFY/LxldJQw7p
	 znBQBhtogN+IZYYzSwHvc5MJJzJ0RO0ZIorzWswXfjo9yiwjFSUPEibCJUWmBsfj3jaK2
	 aN7WoDwMjJDkrI7Ldw8D74/PHMjs51REOS9bZ9YxC9glCjDgPMPxMMOIP7jHZb5yDrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Reply-To:Subject:To:Cc:
	 References:From:Content-Language:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=pK6yuTtwfGKihMYAJejSk4pQxGMBffJlrpdPT61X1rM=;
	b=HdOzPWWWHU3qM1M4qxNUEVOgK4fu0O1AnI+uoDhS6fTTwtRexzFW9LsAlgStCDsuiupk
	 fZxieXZJg3kIjN16/wNva8pdhGuPfhA1thVXfrgETYuwDdp1I6mFd889mbjDpoVEHpgfF
	 NMNriWNdITw7w6w8/bdctP/UtMlC0nM5MAymDxGsDZg9JsGrq5OFToCDwsUmB/8tmUhnv
	 10hJ6A2vE4YphtHfPOP54QfQg0lFQF1qvmUuAuQcbuIEsa7fP0FtOulN61xk/EOBR4/vs
	 QYyOTMvgbEyDmRwSJ2HyhrGlRcqDKFhLXj2K91VTG99LyFuGD0FD98pK7Om7kfziaew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=6wind.com;
	spf=pass smtp.mailfrom=6wind.com;
	dkim=pass header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=UDbxSHDm;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E197B606A6A2
	for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 10:37:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E197B606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=6wind.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=6wind.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=6wind.com header.i=@6wind.com header.a=rsa-sha256 header.s=google header.b=UDbxSHDm
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6756bb1cso6637785e9.2
        for <netdev@vger.kernel.org>; Mon, 30 Nov 2026 02:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=6wind.com; s=google; t=1796035048; x=1796639848; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pK6yuTtwfGKihMYAJejSk4pQxGMBffJlrpdPT61X1rM=;
        b=UDbxSHDmXWBxaEm5UFcK8/HVkk1FznXgC9PiwbpHdgCi0MY9gzJjZZgTnpB3Y+j85n
         yk9a2QF0b8lOJ36+xwaJ3CEBM9t4m5O7h9AhJQNRDyPFiTq4acV6uAcFjmvj7KsuosLK
         ekF4ffb7xAnSHHp1QANCfep+gAEtSeDTaAd8TVmhnKP7vFqf3HBfPHnRaOLMlg+x5VK6
         +8V7SQd6g6XQZZnA+9f4r6/ojwo0RA1CcYg8Sz2ta6h28opNJUoUKV751GJq4tgA1UEA
         Xvs2Lpun0xHh5Vq8bVZbLaLMx51COhd30W36+05X0CelUfAk/QIbosqbrUtKRZPcrgM2
         MR/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035048; x=1796639848;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :content-language:from:references:cc:to:subject:reply-to:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pK6yuTtwfGKihMYAJejSk4pQxGMBffJlrpdPT61X1rM=;
        b=rHwp/njJfLM//hWfn6jrh75eXMsJIlEjXOEylGFOK74KsQur9yw6icumfLtk/NU8di
         h7ONQoSS3blehPWLkr7YL/KYeMXCWvb0afCEzdnkBl5joXGwqEvjIyEugRwp7xIr0XK5
         fF8Ar3YOmHCLPxsjFDIV2FQWGHTYOgmp/wKvq9kkfzJekNdwM1U5xbLkRZyXS9ryDv2N
         lp1T1U6Kdpr8g7+MrWygRLyuJXKpEU8ZLQXVjFouunW3NqkY3KTE7qXzSdI8PJGo2igs
         lp3wbga43qi7TAdSZCeTMBrg7gsXoJWBDoAD8al7ORodLWWQ/rNM3e9EFX3jNahxusj8
         mdVg==
X-Forwarded-Encrypted: i=1; AL+hErHc6W8d+O1J4iAclK6JQm45DCrRLak3bN4itBi+LM2GjsuQWYU3s0WY39/PPNhMNDGEDpA85/U=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Q0Zqd6Z77F84+P/C9SFSBnG/1RTxH2mk/G8eiDWjhymNTlvv8
	HeejMypJSEwNKPjB7XqrzKmXKIhL9ZNA0oQ98ciSP8zyr2tAeQefbvUUxJhTS9vBwT0=
X-Gm-Gg: AZFdTZc+JjVHxQtZMXl8VB8nOcrLJ/y5bCYa8B7NYrH7au/BGSjz3PhlFI/W11Es4RK
	HntDT2vl4bV3G8zeJwj2R1piyJlsvQKPRUZdpOzHbazdybiPGWbNYbq+Li/BHWd9/1GVZwInWLo
	ihpP3knaFG0AzJ0H/Bib9PCttnJwCvDYOPquAa7sO9C0SXvmobxfdCmC5LXjA8hlACJCfRt1yN8
	fecJ9GKKfmL+wcYlAdxrbUyDNCJzJh5Ah2iWqPI1r9n8YZob/aYFGqZmkE+ztp+x47idIhS2S7F
	V6Qxe6aZ/sOskiyT952e77LA6uCTkFWo5Eoop5ENbBDEmodrXk7ZrKmhl/H13TWriDTz+zLIhf8
	6TyHq93IKymNjJxaO4tONMKnUYlEg6/GtQGhRw1fRxyAqQw7KTpXPiCKxTJtFr6lJeG8eNCR9R9
	uiO8q2QeQ7wEtaDjqDof5QWgeR2QOBvHwo7AnGpArSB+mApq2m8ozp3y2umHQt4HAL7HHvtmYu8
	ci0c+in0xRHKzbpKIS6cYuTr6BECq6+uulbjQbNpDxBkpXMtqdqshQvDiO3a0Ly8TjaXjlq2URQ
	ijGoV8BcQHW/8HLJBT7xwkXMpeC43VNhblJ+g7AZ2KT2t4NHOUt2fThTQ95ZgLdrNOIhPUlTUHt
	nsw4kUA==
X-Received: by 2002:a05:600c:8284:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bb887f55c1mr608784655e9.2.1796035048282;
        Mon, 30 Nov 2026 02:37:28 -0800 (PST)
Received: from ?IPV6:2a01:e0a:ab7:2110:6a1d:efff:fe52:1959? ([2a01:e0a:ab7:2110:6a1d:efff:fe52:1959])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3c4dsm53727505f8f.46.2026.11.30.02.37.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 02:37:27 -0800 (PST)
Message-ID: <57feb920-02ca-4e10-b35e-4234f5bbc0ee@6wind.com>
Date: Mon, 30 Nov 2026 11:37:27 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Reply-To: nicolas.dichtel@6wind.com
Subject: Re: [PATCH net v10 2/2] selftests: net: test joining genetlink groups
 no family owns
To: Anil Kaushik <anilkaushikwireless@gmail.com>, netdev@vger.kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, idosch@nvidia.com, willemb@google.com,
 jacob.e.keller@intel.com, jiri@resnulli.us, fw@strlen.de,
 martineau@kernel.org, v3rdant.xiang@gmail.com, aliceryhl@google.com,
 linux-kernel@vger.kernel.org, nhorman@tuxdriver.com, shuah@kernel.org,
 linux-kselftest@vger.kernel.org
References: <20261127032246.2886407-1-anilkaushikwireless@gmail.com>
 <20261127032246.2886407-3-anilkaushikwireless@gmail.com>
From: Nicolas Dichtel <nicolas.dichtel@6wind.com>
Content-Language: en-US
Organization: 6WIND
In-Reply-To: <20261127032246.2886407-3-anilkaushikwireless@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Le 27/11/2026 à 04:22, Anil Kaushik a écrit :> Check that a Generic Netlink
group ID no family owns cannot be joined:
> 
> - setsockopt(NETLINK_ADD_MEMBERSHIP) on a free ID fails with ENOENT,
>   and still works on an owned group.
> - bind() with a mask of free IDs succeeds and joins nothing. With an
>   owned group in the mask, it joins only that group.
> - A socket bound to the free IDs is not a member of the NET_DM groups
>   after drop_monitor is loaded. The test unloads drop_monitor again
>   after it loaded it. Skipped when NET_DM is already registered or
>   drop_monitor is not available.
> 
> The free IDs are found with a family dump, which only lists the families
> of the current network namespace, so these checks are skipped outside
> the initial one. It is found with its fixed nsfs inode number, which
> also works in a container with its own PID namespace. Kernels before
> v6.17 do not have that number, so the checks are skipped there too.
> 
> Suggested-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
> Signed-off-by: Anil Kaushik <anilkaushikwireless@gmail.com>

Reviewed-by: Nicolas Dichtel <nicolas.dichtel@6wind.com>
