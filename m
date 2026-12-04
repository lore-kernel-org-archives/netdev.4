Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796410151;
	b=r1de9ZfkHCHTdKsmZgvvvxgmIE3XNtDhqGlFGEt5Xfs/hdQEWObVuGYGqR0mOFdXqIfP
	 1VWDoI46CCMZbIM9YtenhAMEaDThBXEsXfYV9lgzUj8l8QYnP8U7gZ0t5BjkKNcBa5Bz+
	 qPYaC5j4lW/JG4IA7dz2noOoOCgel7nGByxY8EDwmShCWSQn3haPXOBNnA0LdIIXJLSpF
	 4x80V2/ISc/hOTbhDk86dXXgCzofSfRKYEVulXc9M+JYmPPTdMDkt/b4pyWHPtlz8LHYs
	 RR9D/BXGu42RijLwUlOCXt2u9wYSDfXRcgSno4gZtnytznOBNhQscuaWq/A9gHekgYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=HHWuxUys639vCqmkoZvTNoRCWrtSeax5DMTkVx+kyZQ=;
	b=xRYyJKM2qikt6EZTeEkqEcoPbcrbmFoIUAF14zUsbcSCLWEnZRdMHRVvDo2jj8aCnfSR
	 WpVdH/TdzpJpsf/R+EVdtN9wX6u/juVJmFftuEeg+6vc6GThZedCVfVJy3LxfoXLK9PzF
	 +vVv7DvpsnemEN1xqKhqXddkkEAZmgtoBNPT6DnDLTyUd7PVEi1laJZSkcGQPcXJRp/k6
	 Dpad393QG7Sve730bwc1uQBaojx7R+LLyOIqhjB//ViELU26qOzHYpucSeuOaIICLji8l
	 Xx9YCOWYjU20obkBJ3I4I3HPwpBF9pJa7UWeH19osoHNjruMJ+0axL9UU3m5c+3KmoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ICmWZ3t7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D4FA606A698
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 18:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D4FA606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ICmWZ3t7
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so879a12.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 10:49:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796410149; cv=none;
        d=google.com; s=arc-20260327;
        b=OWlT/Qma1uvHUtnRAW4E5nJI7EZdXbGip/Tu7F+xavrzb/K+3R7yPB2bFbL3W+SyJk
         4cb8aJ++/UfUImJedCrGWz0WP+JJNb3pz407qIHryhjmvsdP9iRslmVuLKaY6BCLUuvg
         QYCmzPgiUbz+72vc7qPB5zgBAn3/GC+7SJfmuiEi8pa/rXr5X2mvcevE5ux17mfKczZi
         hO1YW/IgWfi+BbI9soB+ztWP3cyR7k7AiiK46Fw8Jkb0TuFZx88XTGIOdSyzDMH4pUbh
         DEWad1oftyNI+yGDWXkQiQxy3cerMGevVLUnE/Bv5dtySjVB7Ipnos+HCDFkwVetkNWA
         TJrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HHWuxUys639vCqmkoZvTNoRCWrtSeax5DMTkVx+kyZQ=;
        fh=11bw4lRRNZ9t72EeX5ACafCpgbysXkIgLqkBoNJtylc=;
        b=TF6BBxAM8SjIidyrH8ZOOyD++ZPSCHk+PTbgp+Lx3XmVJif5wlkzzppNFtQ0wA1jYY
         HlKvqLQG5rSlTt4ysryVss6MhYJ0DOVHlCKqmwA+ai1gwboEX9iwfuSMomjA7HGEEnmA
         krCnBKNsbtzkhTb4LPU68/Ab3N9rIUuQ+Qn9PDRdGUzjx9VYCIJHNqlmu4GouJPJ3COC
         bLav7mz96+PUSAaDnxN5augFVLZnpO8wUgDOWInBPNKVkLJwyq7qKscBZYc1BZv0xsL/
         nG1zz1X8AzYTi0cJBrbGDZFdNZX9lhVI9J7VBoIIxEKJLiHob3/W+Tf8QkbvZMrGT5Ks
         bCVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796410149; x=1797014949; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HHWuxUys639vCqmkoZvTNoRCWrtSeax5DMTkVx+kyZQ=;
        b=ICmWZ3t7jLibf6OZE5lt3Cti1uyJsvd7GRJ1yRLt2t1+URB5BuO8T4+bkAG4RaCmWI
         ehQ27utAwioAo4Jy7X00goeKkWFMJvsM9MQQdtyYhgR6ToCt5JdCp573OiineN8XOgF3
         jfSrkJMpgb/TwKAOz4RUy2E2fs1TRAGQ/y6BtdQP83l8awycCPDVZz9Ee2hT0VN+P4l2
         buiv7H/yep7KP9yCwytW3A1wrfSxoLwLpiBGhBjhp4CAnM3Qo2y3XBvqyEtvh6bHDrc2
         K393vYgE48ZHHEjRoraiE/hf9B/MzCW6T4TYB4KUAEPDYn4Gh8Qa6kW9scF02Zax6Zvq
         6C6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410149; x=1797014949;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HHWuxUys639vCqmkoZvTNoRCWrtSeax5DMTkVx+kyZQ=;
        b=TnLp1+QZF2eBQAuKCY+rt3SDca1+FmwmxB4WpchI3AaFbtTMzEq6KPSeSE9j43oVVF
         dBT6A1b6KtH1K/4x60yEIyiRN40m4Eo/20FzoOaY9QzNHbB82Q/39Ra3J/CoTe9i5zcb
         vgofvPo7vthH+quTKvhAcaxsjQzcKN7onuqJjhrQTHrw82xQ4/OyomDYAKzHYUDNm2XJ
         8GiAPREdE+K5ZN/x5EIZ4y2X5hbtUKNJMZ/zD+CsiHEwifRXTJxaz6+aD/4miF1rSPge
         cPM434IslSKL16ZOZ34wNn+D1Tac4EieLiio+nYKjviGbgI30zngYhqRa+uR7Pmu8fUj
         vIhw==
X-Gm-Message-State: AB4q+uFaZABpX+cU14X+R2R6dJiaqTRJS1lxRMay1pg0s3fZGIg+LjW/
	7aubhwtkaOx7IgOknzZCO+fJzNY2H+E+XQPds5mzLHmFnQunWx5+Z/8dMU25zgj81ovfE3egmns
	vXUOYro7u/JYFBA86z2pUqFXuVRpj068uT5kB2hT2
X-Gm-Gg: AZFdTZejD/HZHR7u0CeK3FapM0G9Dfz3X0g2JQLzeSRGuCWnrtb4C3vmguKJYkVxhrU
	Uoj5x9Tk6pWnWfLTrkBYx0C+t8i5Q7oGfEo0TGfsOtIhZURgtOV9/a45PAZCYYw/i2e3vZFQ4Ru
	5NkWMfcUl1h0B/paJorx2KcjukU7IP1KWEZdmvaRGb7JCmZ85xK1CDx7vKmyow2+Qb8gPlYrkKb
	O6+CCgQx+0oAOiDrYYbQ3k+ncyAegFFMoqBw4U95uk6UdBya0dKCXknT/i2XRcQnrtp49bcK7AA
	g25uwrjyNezlBOw98aSw4bQ/8gnazT31pTpisTNUKkzQY9D5iPW2MEzS28fVqpfC+ecHBb01AIy
	pLvV4qHOHSD7h9N6c3B/mcFzcMxrBQPQ+MdSMsGghLoeTb+q+g/PufBmgFcVAdwIIdXbg35WWwg
	WALk8Cl7L4trH6Asq3c3xbvvbofMipCJ9+OlPHthvPWJvcGY0=
X-Received: by 2002:a05:6402:e8d:b0:6bb:c9ea:bb82 with SMTP id
 4fb4d7f45d1cf-6bcd91beea4mr2533a12.2.1796410149157; Fri, 04 Dec 2026 10:49:09
 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <62d1a0251d6eef295df7215f274cce53dec2d6e9.1796329894.git.tavip@google.com>
In-Reply-To: <62d1a0251d6eef295df7215f274cce53dec2d6e9.1796329894.git.tavip@google.com>
From: Mina Almasry <almasrymina@google.com>
Date: Fri, 4 Dec 2026 10:48:57 -0800
X-Gm-Features: Aa3M54rmc56HWwjnoHA2V5la-LXkaKjmvD6qOfB5UabLHMZPY8ZQxCZHfpPAaAc
Message-ID: <CAHS8izMK78wmAiYvsLL4XAamu_UwnyCE=y5+YYDBgHEKSzS6dg@mail.gmail.com>
Subject: Re: [PATCH net 09/10] selftests: drv-net: devmem: test unreadable
 kTLS RX
To: Octavian Purdila <tavip@google.com>
Cc: netdev@vger.kernel.org, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Neal Cardwell <ncardwell@google.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
	John Fastabend <john.fastabend@gmail.com>, Jakub Sitnicki <jakub@cloudflare.com>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Sabrina Dubroca <sd@queasysnail.net>, 
	Shuah Khan <shuah@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>, Kaiyuan Zhang <kaiyuanz@google.com>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Matteo Croce <mcroce@microsoft.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 1:09=E2=80=AFPM Octavian Purdila <tavip@google.com> =
wrote:
>
> Add an end-to-end devmem.py protocol regression test covering unreadable
> net_iov skbs on kTLS TLS_RX decryption, verifying that configuring
> TLS_RX on a socket with queued unreadable devmem fragments rejects the
> record cleanly with EFAULT.
>
> Bind the devmem RX queue directly from Python rather than via ncdevmem
> so the test owns the TCP socket and can install TLS_RX while unreadable
> devmem fragments are already queued.
>
> Assisted-by: LLM
> Signed-off-by: Octavian Purdila <tavip@google.com>

I would drop this. ktLS + unreadable is not an interesting use case
worthy of a test case in the tree. It's just an LLM-ism to add a test
for everything it does I think.

--=20
Thanks,
Mina
