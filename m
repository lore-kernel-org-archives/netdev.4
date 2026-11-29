Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795995340;
	b=XOrWJpUeeLQ9nVp56wPsQt25YhVPWKpfIQ3PU1Hj0BDvZLVCCei7E0xKXTnnBBhVoRyi
	 ezcrkDKhJ/iq4YxHEqD65nOKz7KBWCggtMH0z4lf7VNKWXhWIi/lGKFPVpoR8Anw64Wz+
	 b8BIBUpAxoU67uxbKzOiXAEQ/5snfWKKjIJ+9730fw/oTnIpirdKCSS7t4s816oyhJZcp
	 JMxOxoAHgx6wWH5RLER0bIZjYrZcNkojY+IJl3GjTvZ5qbjS9pjqkhE+n2LMfBv6c6SQj
	 lPR/yTeXPtZhEZFnFlKlEVfwVVAkiInWhzFR+VDcQEmSxa/INP+zbIT/ogGxTd12N8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795995340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UTHdjcCmV1UkcczFe44RdM9f5YHOdBUS8ntIMI5PY/Y=;
	b=fzhbThlm8LysStJJ5zJJkPs+D9s3FoCzQ9CogKTwQk+gJGR4lZC52DQ+0f4nhPXOyRd0
	 AgLVVqHZUiyhwuHs1Pm3yucYCC6yXTLbKJjil2H+nMgw9u3LR8ndM4yAbmeLapnMuNNCf
	 HGj+exUd9hEi4/Wi422JSeQPq0QukL2/VcXxxERC4BUUjCNMszDy1UuMJSUI21cG2DSIf
	 pJafRFvjAfsc9OWLzfqm0/CZ9otRqvzNHf/CSHpOhPX7xryT+AHFdK8j/hiYe4jJT/y1l
	 DjBYbcQfriVaV0MZuKnrbNdA8UsNZGFvvjvF/A250C0bNft2pXBM/N3W9MwLHDG1yhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UygvswRG;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6152606A31C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 23:35:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6152606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UygvswRG
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f020d0169eso47815665ad.0
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 15:35:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795995339; x=1796600139; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UTHdjcCmV1UkcczFe44RdM9f5YHOdBUS8ntIMI5PY/Y=;
        b=UygvswRGJh5tau4UiOcnSXd9fLzidPM/d5ro9RX5Ao1qugykw/4MK9wJKyfDF78AIY
         SQvmOvRi7BLm9dg9YdteZBZWUie4vEgjhDHPMyC5GASyl6XQ8T6JOSDAzUs4m8C5syjn
         KPnhIaN1UM7ycSBvzF7I8WXtlHH4Y9h2fZXWR0lYIX/f2V6jlJ0QSA3OQgXBy9EwDXyG
         yJX+xPCh+ORdQNKT+erksFl/SjYHxRx5oEYnIok3rBqDhSLIt1+kG/EZ5NyVTOuu1WTI
         TXLUmE13mhF/x6HbbJexOSbWIKdYkCffQpEPq/WA0P6IcrQh3rqZMoC/3VhDmRjWhcRa
         yw5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795995339; x=1796600139;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UTHdjcCmV1UkcczFe44RdM9f5YHOdBUS8ntIMI5PY/Y=;
        b=cUdwJ3PbTeO3e4WWWsPfCUvA65yOQohOq20MPq/FmqqgD1gZ2+WmpDScXadjP0V97n
         Bb9Ws3IGhpm3YxJhk4Ae2+MVRSLjkH7CKQWGjVA8hNqGWuUreGdiydL2AKoVvy/Eclaw
         fPDSmmJfApZx3pdxny7UcZ0q3FYC7JL1VNQehdH1GxHh/S7J4KjVIZ/u4RNgf97ZX33J
         mynh6GSSMo47Jc3FS/qzfJN/nC2UQsPYWfMjKzxsBdL+aJAhzlV8QApaiJ6NRlS60cPf
         l3LElTta+APh7X2+hqYVa/QRDCbaJRtnDuEde0tXNV+VCOXzBOm4fsHs8qxsD7tp785Y
         yQKA==
X-Gm-Message-State: APuU4Z8tGMQ1VQ7h/cT6KZ/mxBzeb4DfPaH1j8MuazvK6Fr9OmOQGhgj
	iK4cpjS/x3qnAWd51HBnRvu4OcZ06l3V4f3rU6FzsX0Dv0wscdmQzcBn
X-Gm-Gg: AZFdTZdh6yOOTrba5qcSvPeTOPC++EkXFupktHq/UIdJZSsPpwsFHgWsxZW4oaGo5xB
	CQfGi54vp9oiUZq2MKAShTmUUp8ZowuuduSUe/bvishs5w5U2hRf1UntFklsSDDdrM+B5y94KwY
	8o96VcKZmp1r2d8JCTNCY34ozLXwUAyfBentpwwrfXeFSQ6JoQwKfkahT5qzBcXHMgmXtNROSHz
	Z+veFyjHq2eFlGVogpjeOtevFXaAXDNtFTVus6FEXq0jeSi9Mk14zs9T/vdsdC27FVvtD6oOvht
	552wceapuGurzL+KyyUPik4XLpe0bgA3es47Q4z8XHvBU3fPOK1X8Ly4ygAgr/DX9/fKamhKC+/
	6adSOFdGvQKwmD82rXmIuForBkYAWtyZJcERSSp2WKkBElnVo4PL7hfopWFxHWUdm+vgGWuC8zU
	t4RxVyIvreQLmZxt5p8ievPXWq4bWFgSRnSuUZoBl5mRlrrafXUHVvzjkV8J7UDpPzirSTWepSK
	jykEm9BU0Hv3Zx0zmTRCNfa0dWio7X6h1jYSMw20b5qdsBBofumv9oK0Pl6yOTwuLmQzYbn47XX
	6KlKeINXBd3ym/Gwb1MUQVajoMNERXgITktFBYdBxZyDz0yNI7arbpT4wIdTqDvkXSX1p39NTQ6
	e+bZlLIMhxs6xeuiGVtGl059uny0krk32zg==
X-Received: by 2002:a17:90b:4ec4:b0:3b4:1926:9e96 with SMTP id 98e67ed59e1d1-3b41c8ff5b6mr29863501a91.35.1795995339022;
        Sun, 29 Nov 2026 15:35:39 -0800 (PST)
Received: from localhost ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4dfbe54a2sm29879553a91.17.2026.11.29.15.35.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 15:35:38 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sun, 29 Nov 2026 23:35:38 +0000
Message-Id: <DN837O4KWJ5Y.1LQ3W9CIXP2FK@gmail.com>
Cc: <netdev@vger.kernel.org>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Simon Horman" <horms@kernel.org>,
 <bpf@vger.kernel.org>, "Jiri Pirko" <jiri@resnulli.us>, "Victor Nogueira"
 <victor@mojatatu.com>
Subject: Re: [PATCH net-next 1/1] net: neighbour: skip the stale dst lookup
 for a redirected skb
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Jamal Hadi Salim" <jhs@mojatatu.com>, <willemb@google.com>
In-Reply-To: <CAM0EoMkHcEp3g2zmwU8reyt2MmiuZFB8O9wXkeWFsS_Em8v6qQ@mail.gmail.com>
References: <CORE-J9UK.v1.r0.20261120103344@mojatatu.com> <CORE-J9UK.v1.r0.20261120103344-1@mojatatu.com> <DN09UU4NHKLV.29WR92GGDPBP5@gmail.com> <willemb.22774a928906@google.com> <CAM0EoMkHcEp3g2zmwU8reyt2MmiuZFB8O9wXkeWFsS_Em8v6qQ@mail.gmail.com>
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

On Sun, Nov 29, 2026 at 02:39 PM Jamal Hadi Salim <jhs@mojatatu.com> wrote:
> This is a bit confusing—what is wrong with the code as is?
> Unles you are pointing to what Alexei said - I believe that has to do
> with the commit log (and not the code).

Right. Only the log. Sorry about confusion.

> Alexei already acked it despite that.

Yes. I think the patch is fine. I don't think log change deserves a respin.
