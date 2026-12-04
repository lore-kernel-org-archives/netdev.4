Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796419548;
	b=FfaWggolL2UYKxwZOU7SDJdCpU1jMTu0QG/P4yrYvmciIhGwTdTucfw9AENtA49lo0Rd
	 IqTE3GeKfhqGzQGHnQCZh5bHqilP26pXPv56YRgAQQ6DMf9WSojQdz38RikM6JLf6PlSn
	 hA7/S1gje0lIcPc8kyi0BCZgM3AiNkL2gzglMRVpcpRxJjXasCWtksxoIvF5sfsTxT3z9
	 9u9/xKMwLMCYyVz22Q/bOzHIHP2U3DBUAc5k6Lh9MHWiQWfTO0wbO7ijbWAfpX/W3xZCT
	 siCzfZA2dpeEreCkQ5NXMAC8nIdrxIgnzWh8k7L0RdrDoTgXOZ6hPwrTxt7nJKFuthw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZJV2n2CSVExb1IVC6iLI12yitOyXSHVbugedT+5yDFA=;
	b=P+f3gUhr8Exr4vl//WoMCynHJJ2sAvs1Re9TtDhqTnniAWq/1V2PvTjcQYxI8Tv+YSjS
	 9A6b6O/lT16eRULI/qEopgjA548dl+hBjr6nr58E6R7T5mrCkSAIBA942do9bvkbARFH+
	 lVzjuZOeSnn9UFpTXQ8lQqxPkkCxH3lHQC/AQogiSkyYzzvHDj6GQyvn1aGv2ju/DV6Qj
	 nGnbJh7Fe5Gjh5W5AWx0+XccP70l2CkM5X7bQLIGyVBAq3wA9z6rzLV7PQHtzNWRF8Q+o
	 AXCxO7l/tqBgG/VwM7QRUFO80bsHqmaNuXqnNzH5Pn1H6z+OP7ffzGpBFrzbWOpoC7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AnuNTocF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE279606A32D
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 21:25:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE279606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AnuNTocF
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b869ea8224so3231a12.0
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 13:25:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796419546; cv=none;
        d=google.com; s=arc-20260327;
        b=MMiB7iaUkYLbRefPJzvOTkN5ROZbQBnxAZedZCOQPAz29RvG+LYezlrbrh7dacJ473
         Qzbx8wYeIBo4iGMMzWDxFpjaquau5RFCGlYrNaIaHHFRsXUs8NyisarxAfyPHCZNph0Z
         US8Ov4fpBv/wtJDJ6haOx3cLlRkzF6yz/0MpD6mhl3HXZH/dhs9Ugml9n1HeLE4esvwo
         gG9NvyKo13/LPNH//sVIiOCRCZYKvAUeU89q7q7hrLYArmOf++QpbU0O6ky9gpu3WbWh
         1euFo/8aG1fp6QnSM13tSqtpxT0dE60VpyCS7Jzk+pUCXUvbNhdI+AfsVRK36Na7l3HJ
         aCOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZJV2n2CSVExb1IVC6iLI12yitOyXSHVbugedT+5yDFA=;
        fh=xiAb0BpPtlw5nbO1kfTUyaKKNx59ie45tiZMWK4SZEY=;
        b=AQzGZtBc56ydOUFRJmZI58M49DjqglPCDiLo3xnEeMb7tpUnw6o40PPO6D0WSOS/tq
         hnnxYNp2PF97aQ+hV3n6GeCE8l1Gv+GrAa5/Z/shY+L1+7nynTVvr0BEynCmnopKsInT
         omuUnHL+eW/h7LWlR/7py5zp/T4IBXJbyHycwziyz23EfjYePmfdsKD4CR91c6eADHDq
         oN1Bi/0WKK+gbTSGtVXDyABWPg7XnBOyZsUeLs0ASPAkckijiN6sqPqKLflUzLQH6HEq
         8zfkbKeTdZP/7ZqVhXR0tozbL/zOmoXBiHn4pgSTKOqvulFmDvcUaKVwr5Hf7JGQV0/Z
         KkzQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796419546; x=1797024346; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZJV2n2CSVExb1IVC6iLI12yitOyXSHVbugedT+5yDFA=;
        b=AnuNTocFtIit4eL45+wOcbn4LUFgu6i2gFthlZcTs73etJrvlotw/OX02Rc9LBwGIT
         XoeeDEX72m8PL32rgThuhYsvLfiyJnpTYSOcyIgmbATXsgbSDn8gGA1Y00e1hGp3sgen
         tW0PtNV8wv9u/shKU9rnrnr/PWqIhLJGZv+ZBSPHBTK02KL3vw9z4G3wVx1tWexMqPbZ
         Ddki5K8RvOdVW03MXNcCM1hIjCEg7xu5CZNGewCXgKWMACkPLtUicZG3V90D8h1v9eYL
         Bzv4WWKHYkHlAMwGqbevbKIuoPzSkB++Nt15n0Uam05SLYC24+EndRQzVmQ+STsAwV0m
         qeiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796419546; x=1797024346;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZJV2n2CSVExb1IVC6iLI12yitOyXSHVbugedT+5yDFA=;
        b=BnS29GW3IlyHGD1u6+tM7vEThwTVRm4d4jUH+cdBS+egPY4bA0vOZTTsYHj2t3h6jc
         6r801k3MkmEtd4sBIzZzrDQzFU7DJN8lVKEQywsfod/VZn2dyL47TMnhx0fVTxE2qVCt
         83jHV5VVygXl6GYSiMoJa64hGLaB4Snm6eO8RHNp5VOZ4aYdW+kHtsILnHqv0UJ2SykW
         w3gZDLCcGAPXybojGVJXqyZww5crzHNR2kaOxYd9n1RRnb/G8tcdlbIag2q7z0kX8VEr
         uOmNE9CXiJXTN2h7CbtbQbPT9GBBILE6xm7P6rGpDyNpHUkiHxmW4ZTAObNCyInF5ZTV
         cnMQ==
X-Gm-Message-State: AB4q+uGquGUUBCOZGMpU06+ijHtqxYvluW33Z4Sssr/mg+hhWjFlSd4u
	bkASp29cQuH/UEKMNq4datP0QtiQHb27B+VYv9UgK8tufA8dlJZkmMSJcabRlNEqumZYFpBaqy5
	McdQjqYXpdneGDWzCJ1auueaRrjFFPAnsKrQ02/RY
X-Gm-Gg: AZFdTZfPdTQ6hWvZGl6N45mK8zJ7aZt2nB9FbiZ5jTVqUd8jq6PjqhhhE6YIuRsXkGq
	aX0zMzdICkPNg8zIWdjdVyKoG2XMgs04ssiTArBDELStmVLpunwOP17E1c6xG0QNkkxQ+g+BauA
	OVtFgak4AOvPTgWtWBcJz7V+rbzFF3K+OJbPX0aBdq05P+d/9IoPxzri+Pc++1LP9DdAO4ZZhxl
	XwcQ4jcMyWr5CjaLONo7mjJk5Z2tkLM+U2IaqaCYvFP5JGY7ZL9KArOLDbi5QRd5EKIvR+O6Kh8
	Hxsf7aVtSvRzse2fj0ltIJOgRB/9lEsHf1zFgdAgXghzuK6xjqTm6cH5CuVkyeS9qmqlBMJ2OjB
	tBfK3JB6WRLkX6r3OuWM4s4Vw3cJNlLRncnMPWX0lDHQuuwl1cZC7sT8P4v4=
X-Received: by 2002:a05:6402:c745:b0:6b1:b3bd:1576 with SMTP id
 4fb4d7f45d1cf-6bcd92d392bmr10155a12.8.1796419545765; Fri, 04 Dec 2026
 13:25:45 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796329894.git.tavip@google.com> <45de3e0b30489d345270cdc5c582218dc119cc31.1796329894.git.tavip@google.com>
 <CAHS8izP78r9EC8B0UQ3Q9gx=bZ3TEpget9Y8oyNdBeUQHvXYEg@mail.gmail.com>
In-Reply-To: <CAHS8izP78r9EC8B0UQ3Q9gx=bZ3TEpget9Y8oyNdBeUQHvXYEg@mail.gmail.com>
From: Octavian Purdila <tavip@google.com>
Date: Fri, 4 Dec 2026 13:25:34 -0800
X-Gm-Features: Aa3M54qfMZ8eIAQC6dFF93e3RZT0UBSy6CpudlVkCwQiQPsnhz8sNoOtSvTDstg
Message-ID: <CAGWr4cSdm-=eJxmsZ4wRtJooXWb8RneutEGro3YAu_1Aa_0TpQ@mail.gmail.com>
Subject: Re: [PATCH net 04/10] net: skbuff, skmsg, strparser: reject
 unreadable frags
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
	Matteo Croce <mcroce@microsoft.com>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Edward Cree <ecree.xilinx@gmail.com>, bpf@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 10:59=E2=80=AFAM Mina Almasry <almasrymina@google.co=
m> wrote:
>
> On Thu, Dec 3, 2026 at 1:09=E2=80=AFPM Octavian Purdila <tavip@google.com=
> wrote:
> >
> > Scatterlist and sockmap/strparser consumers assume skb fragments are
>
> Is there a realistic path to get unreadable skbs in these code paths?
>
>

Not sure how realistic it is, but with standard queue-based devmem RX
(NETDEV_CMD_BIND_RX + flow steering) and a BPF sockmap program
attached to the receiving socket:
 - BPF_SK_SKB_VERDICT redirect panics in skb_splice_from_iter() via
__skb_send_sock()
 - BPF_SK_SKB_STREAM_PARSER (> MAX_MSG_FRAGS) livelocks
sk_psock_backlog() retrying skb_linearize().

Patch 8 covers the underlying helpers via KUnit, and I verified the
sockmap crash/livelock on netdevsim.


> --
> Thanks,
> Mina
