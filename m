Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796423176;
	b=x8V++uIkG4rdk+tEG4FolGZB/ciYCslyZQzH7g9CO3Cy6NJvvk3lGwIIH9KRPLQ2llyR
	 SXJuUHpsuNPcqAKBkSdUh4DROuWzyTItVCPCDJtNQTxd9OmDbvc/ONUhSING7YR/aoEQq
	 PJZt6A9EBfSg/sT/rRv1JjVzh3w1fTUibdK8OiDBBjlMTAMNKa/kVt4Mw6VSkptBst0iD
	 utPqtrfV3sYonCfb9TeLg3P2oMV4Vs3sNf2OV7dKjwgoiLr5UagWBUL2QBDLBcnaO4Ht3
	 s2okedB/KhWwoe+ObeI3DRIJ0S2SuctuGutw7hOHYsYPqsOoMZevbT6tLu6yG4e4z9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423176;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=C5IJh6Y73T7eaJNxS8vIJWQYlTN0ZkXJZQDgBwjp164=;
	b=cr1OavUVn7qDBRbYG2ugWRSqSbpdVGv2dt127h2oN49YqSw0QbNLKCXE3jwnbVmnbJAY
	 oleOQlz1Vs9IHlbf6LZl6cxWYnsfnhsjS9Jh9vy0grQlbEBVZ/W/uiz7yZWrPqAbrsbW8
	 vHe5GKyw3mDBKUbtB22slzDTjvjxXcluQekt9d7SCN/bm128McHHGaP3uriVZRFJxEu2B
	 DzHGI9qTegRMwiozezpQG468dliINhpybu4HWjzhdq5LfqyzEq6k0CuLfW/yVdBI2bwWL
	 YUQK/1It1cjZK5vpUejOwESEvkyAUpovp7M7gh8QOi4wGXpIEO74D9kNS3mYzMsB8Ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H6yB7lP2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3E7C606A32C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 22:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3E7C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=H6yB7lP2
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b869ea8224so3872a12.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 14:26:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796423174; cv=none;
        d=google.com; s=arc-20260327;
        b=B3ItUDpvsouVFQNy9vcwKd6uRKGXuPGbt71JRwC3LnO1cSUDdRxWOFuMvBD7GGhDNL
         HRNrahMlAOYbOj5EBXCsn28Z3eiuBikq/97zozQrJZ3uYuRS/sDTfdRi6d32FglqRnzy
         ZX/D+goDabmuuK9+vfeAhqDrlBtCgsfrVN5iPraWRegMbkZ1XEsfzsyscbWy5JpuY2Hg
         QAELfybaUdWoLTdRftjg8HhcsqnkYPA2zraeH87SVtkgGGQeRNzGNBlSsa3VYqoi5zZE
         NxOtVaV+m5ztKes40Z/OmnsSsJCw+CzmBM702pEKoDR45cd7IZkGxYSAbdojcEpCE6ZA
         sVmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=C5IJh6Y73T7eaJNxS8vIJWQYlTN0ZkXJZQDgBwjp164=;
        fh=ONmWYknY1aBbP1TQDqcovL6iEWWPSz0C5wro8F97Ouw=;
        b=Uuc3AXevn/S4nIhm5/xTu/KpxOHVHZK8otnWqwSNNaKRcJfhWyD/1YXxImO1o7mokL
         g3+xiRlb56d2gdUP93OozQbAF7yudnsnCD/ci9LcB3klJHEfCxrZ59+r0ObaH1C6c9iD
         Mo1d4DZnhvAno4YPzCBjcM7UdFyulCBCnjxo3rcy4A60fu7a6Yk226OcsV/ZUmxdMp1O
         nqjqFhIvPSlzln8hbXl6YsnHhsTWls1DQRrzLPf40MeKGYkZKLMz2YzT+CYNZWWuCWyC
         nAE38oCYy+Em7yKvYPWqNW4TP569f4sFnL67P7oZLK+4mKpt3wn/F74+ESlYtcpEvE4A
         /WQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796423174; x=1797027974; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C5IJh6Y73T7eaJNxS8vIJWQYlTN0ZkXJZQDgBwjp164=;
        b=H6yB7lP2Ls1PqijB95jKPLsqg7lo1G33c6CIEUDqQV7jga5qGrOUhgsmgF6eVFeg0j
         3Lg+/2+QeF0zZp4bAH8vO/OagOsB6ZXFCSGQNrZ6lI/5hImdJeZVmSjNo8WVzWZP36tB
         aBGMZRXtPA7mWHmJm50itR/wCiShT8bhL67ggYOkig/sYAnOc2hjc4DxI5BIQaRp2s8o
         llO5eQBLBFN861mA5clpL79pLiMQ28GZ0Qg9YhTa/lORP/Rkp2m3Mx2GYwh8ln3lKkms
         ZweLI51vciv8mREN39GWHnBkG2NovBX6MDZx0BhTKUOTm62zucjufCWsK19tjoTkltBx
         /adQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423174; x=1797027974;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=C5IJh6Y73T7eaJNxS8vIJWQYlTN0ZkXJZQDgBwjp164=;
        b=uw7HkH4CEn5ZO/vmHN3msGWKgqu47t9Qh/mvdXpMwdcTjQANiEvgUXA8CGkLCdaM9M
         sbgXy5KezLdrQCbAj4sQsivFLWfjMMlMGr0Ul+quDE2ebDZ+Zx7hOV9Z5RqXnY7MHafc
         ozl21hacjS4SFZNFjgeGQmpi3jWttwll9c0aMT9Lf6YlBR2WctU2WHoeFI4e0T3M6rLF
         ccjir0OjsAyjaskWtM5RBNla1wc6AXP2GddXzKifuKM9qDv5GeNyOiFtAzMtQNT18pef
         7g+OeqVLPhjty5qHLYiIZJn6RGagwBU26fJnDhP1e10jjQ6i2u83Z35gcY7ebFrmC/Wu
         gGdQ==
X-Gm-Message-State: AB4q+uGjWYcOC94ZcPFLREe5FivbYXFLB/+AxUjnuHI9WU/QUFlNXoI8
	6YoB1o6z38IhJgZYQ7Md096Rmo2W3rl8NKchFZWg12qxaNZe0d5+rkfFqdwnb8dgwrPRa0wSSho
	akczd/Ln/kHfGdkN/aS/QBzWtjz4pwfGNt3yBQC62
X-Gm-Gg: AZFdTZe6Vx7GWUEjgFa5UezISUfHxNaizwk/MObFvFqbBxESeSYCUl998g/w8RAZh+L
	UHMAgHexoBSuzPcJ//u53R0lfNOJh7WKqolBzCpF84i4hHfv0x3yK5rHmWPd/H+ilEq+gTm0aKM
	5hQ2QltbKpYJnvF9SuM3e8mcQBrl+ONlECrRTJK6DigoHAvAZbqHGYKoDbOXSFe379Siqp/vQvO
	E7wRlrUDej3vC00KLq/f0hjnu7H1uG7wCLQYIDFbP+uURem0K/yQyE6wGC+5rdEgeA0i3z2JW6T
	GKldhXs5n+2n5nuMVwQQ/4bGpk4owGXGG3fK6YWZUTwUtqe+S0Fnm7Q6NyNqjae6GUIAOzr2S/n
	wTdpIyVagSYdkYja6GpEX0M11hEn+HbgLGHVBrg==
X-Received: by 2002:a05:6402:c506:10b0:6aa:128c:36ad with SMTP id
 4fb4d7f45d1cf-6bcd92d3adbmr8246a12.10.1796423173633; Fri, 04 Dec 2026
 14:26:13 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <961d3d81ff49e8dd5829a298c8d3a1a11a1e9bfc.1796329894.git.tavip@google.com>
 <CAHS8izM6YdE_MTnhE+hp4e97KQozi2sZ5q5zUSpgcPxzkyeR1w@mail.gmail.com>
In-Reply-To: <CAHS8izM6YdE_MTnhE+hp4e97KQozi2sZ5q5zUSpgcPxzkyeR1w@mail.gmail.com>
From: Octavian Purdila <tavip@google.com>
Date: Fri, 4 Dec 2026 14:26:01 -0800
X-Gm-Features: Aa3M54oW9kFQ4NaFSDG4YXU6iYWU02UVyUEJ8Fkwm6TqqC330kSKcRayojLJ7HQ
Message-ID: <CAGWr4cQx8PZ=MJ42OMvTBVKQ+3YkrmW9+22eEX36OZ_gR0JzjQ@mail.gmail.com>
Subject: Re: [PATCH net 06/10] tcp: reject unreadable skbs on TCP-MD5 and TCP-AO
To: Mina Almasry <almasrymina@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Herbert Xu <herbert@gondor.apana.org.au>, Edward Cree <ecree.xilinx@gmail.com>, 
	bpf@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 4, 2026 at 10:46 AM Mina Almasry <almasrymina@google.com> wrote:
>
> This patch is too complicated for human review for me tbh. I would say
> drop it and post it by itself in its own patch (or even series, yikes
> this is complicated).

Fair point. I'll drop this patch (and its devmem.py selftest in
10/10) from v2 and revisit TCP-MD5/TCP-AO separately, addressing the
sk_stream_wait_memory() TOCTOU, SO_BINDTODEVICE, and
tcp_clone_payload() issues you flagged.
