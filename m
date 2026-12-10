Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928209;
	b=AzVVvz59a1IGkeCmYjCUZc5KlNGu2GwhL1dxtIyr4ZfVhhxH/T1dz5qv0Dp2/n8E1V++
	 fjg+5+k4732ndj20Bgqb9WLWqbByKCJ9NJa+moT0v51TrFsgcEPrKRwl/1JkwanU6z+zN
	 tl9gRCb6648ZTW+Zo31NXVHA2Bl7O6WR6rOQx1+JGaEVCRPiE7P4ByzdUVc5Icw6mT5GW
	 WwIGEBf8a8h8bKJEatRzh5vZZSf4LXVQDvOaxE/pMgpoAsKV9oTpkkiQ6rq0imswmZHfQ
	 jP4gBG0HgmD69mz1jBqIC9qSEI8gZjU4ujgbGumpmqzUf7Ri3m9/Gtl+7fjUdRx88vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=1DrmUXEmZUVPmaQ+GrVKTLAMyCeiHlaCY+YozOssupU=;
	b=meA8spbQS8c+95MB6x7uYnrhnZY6H+7giBSp8xvGe85K3USTiN1a8XmFOk/dCN1qHwbM
	 p9QQIampJbCEudUf+oHscECyl1LsWRwYVbffWUmesohijOOUrAcy7MgQYoXCvX5IlhUsS
	 oVqHBXxZa2l2KuvSur+aHXWHBViTRxIwyufS70ONP/kzy7v0u2eEmwjH4bH2XknxggfLq
	 seTPR/1PJGgsJ/IFj84R9TsuG+JOqzdKr5a0F6Cm4JccEjItnoJ6YtpGsOkLgXUnsHO8b
	 txtuXVWq4zzQHbztO/ARqNYNVchddakJG6Uh+XA/GlObaehO15JxefUqteugoLjsW3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=RnX6EFjF;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F33F606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 18:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F33F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=RnX6EFjF
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so51635a12.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 10:43:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796928206; x=1797533006; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:user-agent:references
         :in-reply-to:subject:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1DrmUXEmZUVPmaQ+GrVKTLAMyCeiHlaCY+YozOssupU=;
        b=RnX6EFjF8Pux6d3RJ9GnnfcQ6DfT0Fqk3sTKONVGxeuMfH9sSofs/fAHEGMEuJ0fPV
         WB09Ub2Pky6PB+Im8I9fZlAqEWfSQQHBnZJBljP64cYuah2Ia4XkL1mPLWk9EwcLfJy7
         oHeNT8M713GSfdAAtiClSbfrRLtew+9H0DHAJvpya0vH6/3RdoYHiEGo/Di4Ot0JMHBV
         mhkEv9ki/VLjjbyxLZoad8bUA/QgiKFjoqMNjkYI0o1PiU8TMJYSCOF2Br58g5Xba5W+
         38Xk7QLtMlm8cKeFRhvBffCorfol3o/IJPFPt1mbSfJm2/2zDkKTGzQjPalyWn/6Ymi0
         Nixw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796928206; x=1797533006;
        h=content-type:mime-version:message-id:date:user-agent:references
         :in-reply-to:subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=1DrmUXEmZUVPmaQ+GrVKTLAMyCeiHlaCY+YozOssupU=;
        b=aK/OkEHkd8nAmPtv9QjWp2pp1Y6b2Np6GaMJSOuC0QrLru2hi54qnlJTrk48NU44NU
         YBdSSozUV+M9Q5AKeEg0xSFDhbpIlgHHDyLX5/ziw/WZr8iD5G35aotGKEPy8KBPI61j
         5Wd0BL1tvpAgn9E26eETzlI/J3nhn4URUJEHdPgdv8rL38OVCzcjH8DJvKwm0JiOtnNO
         L5i6ixBUnfsG9Om0Bgv0I4rOTuHjqTAPFyB5bOQ5Pz342cuL2SbQnPN/ZyQDOp1GTM69
         a8mLVg0H/Qo30Rlj67Fa44LfnOvp9xxKNiJhvRZOy6JYdVtQsFq1qrDDbahZ736IJ7fc
         3Wuw==
X-Forwarded-Encrypted: i=1; AL+hErGGCYJdN0nhInoZ8+ow6S4iRkmbOxDN5g4QeDcnq6qYAV2ZJ91P8xkR5q/hfdNnpfMN1SO1vP8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiRlKQTkQqwL1EtXS6CoB9UxBkSLnZwhQWSqE4SAF0nScD5k0+
	dZlj/Wp+HeLb/JVEzCtMXOXTIaGhrB+GJ7nJUvKBo9H0q02e+JOs9cB4+aKoVorybVA=
X-Gm-Gg: AZFdTZfKvZJWuGh0n/mchJUAK4T/393Grke1edyVnIv/6RhWtN8zTdp0Zad4CQRP5jX
	BBhDEaHmhSkXUyifCyTXkjigTA+quaF+axIY0F1sgrTO9sVCLDgWJKYs9a8ZOsHa2btO7AU4DAo
	AtSQwVqwa970XogKWM8JrLp2slms0oK3uFEi/Fxdx4bpQbVdrRBAI/dh/Lolnx7oEVHCZJDIAgJ
	/MRxLg3T3xccd950ZrA34xe9AKpry8jmmqMxiY1y9vXExAWiFldpSQAwEEY8k5WLbQi9u0MeKbM
	vGxj/tK+7nI5yjr2UBNp3RWijSI/dy/e3OOFVhvNE3i3G7XI3pFnUHkdY1RJUVTdF51pQSB//FQ
	/1TJCyGXiG6ZYsEJO3t+DaiVtbJp0Hbb7BvxxaYcY6lboYLWckhe1xj8AOxLgdxvL09WGxARkyQ
	7tLtr7W4wY+kdSgI93dgxZ3MTEFLyFLbS65FroLhNBxeNIM+Jo53HJ4tLLFR8SpVvPoNi1yOznz
	Gp0KrtFsCFqJzHfr86FHoffFEZT4Snn3qSWNr8g6De7TNJTMAaToy1/TgJhLWjqzKFi7ZcTXATK
	4VcF10ENOA185CKXzcBi
X-Received: by 2002:aa7:d14a:0:b0:6bd:69a:6290 with SMTP id 4fb4d7f45d1cf-6c16c7bcc20mr142048a12.33.1796928206446;
        Thu, 10 Dec 2026 10:43:26 -0800 (PST)
Received: from cloudflare.com ([2a09:bac6:506a:2432::39b:cd])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c16046ae47sm89607a12.16.2026.12.10.10.43.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 10:43:26 -0800 (PST)
From: Jakub Sitnicki <jakub@cloudflare.com>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: bpf@vger.kernel.org,  "David S. Miller" <davem@davemloft.net>,  Eric
 Dumazet <edumazet@kernel.org>,  Jakub Kicinski <kuba@kernel.org>,  Paolo
 Abeni <pabeni@redhat.com>,  Willem de Bruijn <willemb@google.com>,  Simon
 Horman <horms@kernel.org>,  Alexei Starovoitov <ast@kernel.org>,  Daniel
 Borkmann <daniel@iogearbox.net>,  Andrii Nakryiko <andrii@kernel.org>,
  Eduard Zingerman <eddyz87@gmail.com>,  Kumar Kartikeya Dwivedi
 <memxor@gmail.com>,  Martin KaFai Lau <martin.lau@linux.dev>,  Song Liu
 <song@kernel.org>,  Yonghong Song <yonghong.song@linux.dev>,  Jiri Olsa
 <jolsa@kernel.org>,  Emil Tsalapatis <emil@etsalapatis.com>,  Ihor
 Solodrai <ihor.solodrai@linux.dev>,  Shuah Khan <shuah@kernel.org>,
  Sechang Lim <rhkrqnwk98@gmail.com>,  Michal Luczaj <mhal@rbox.co>,
  Mattia Meleleo <mattia.meleleo@coralogix.com>,  Kuniyuki Iwashima
 <kuniyu@google.com>,  linux-kernel@vger.kernel.org,
  netdev@vger.kernel.org,  linux-kselftest@vger.kernel.org
Subject: Re: [PATCH bpf v2] bpf, sockmap: Disable the stream parser
In-Reply-To: <20261209094532.72177-1-jiayuan.chen@linux.dev> (Jiayuan Chen's
	message of "Wed, 9 Dec 2026 17:44:59 +0800")
References: <20261209094532.72177-1-jiayuan.chen@linux.dev>
User-Agent: mu4e 1.14.1; emacs 30.2
Date: Thu, 10 Dec 2026 19:43:24 +0100
Message-ID: <87ld5xugc3.fsf@cloudflare.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Wed, Dec 09, 2026 at 05:44 PM +08, Jiayuan Chen wrote:
> The stream parser of sockmap keeps producing bugs, and the fixes for
> them keep uncovering new ones [1]. A verdict prog works without a parser.
>
> Mark BPF_STREAM_PARSER as BROKEN, so it can't be enabled anymore.
> Attaching a BPF_SK_SKB_STREAM_PARSER prog then fails with -EOPNOTSUPP,
> as it does today on a kernel built without the option. The rest of
> sockmap is not affected.
>
> The code is left in place and will be removed in bpf-next.
>
> There is no Fixes tag on purpose. This does not need to be backported,
> older kernels can keep the parser as it is.
>
> In selftests, remove sockmap_strp, which only tests the parser, and the
> parser cases of sockmap_basic, sockmap_listen and test_sockmap. The
> redirect tests of sockmap_listen and test_maps keep running with the
> verdict prog only.
>
> [1] https://lore.kernel.org/bpf/DNATQZRSALHZ.3VEYGIOVIMDFN@gmail.com/
>
> Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
> ---
> v1 -> v2: Fix CI failure.
> ---

That's definitely fine by me.

Acked-by: Jakub Sitnicki <jakub@cloudflare.com>
