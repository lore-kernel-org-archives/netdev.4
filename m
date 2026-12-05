Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796434571;
	b=sNYqr8vO+lMJkKyGx4DOnBFaCddSR173kQ5pNYWkZMiYn0F4u9lYTEenXocCB7RhpHKU
	 SxH63Yw9zFjFcmRgww9Z2nbjD58BYAsP7b5xmcjv4IRiesI7C9SAjWxw015pRJoQpEQ1M
	 DaDMng1FPXwsizLvZj6onjg1UR9elQeWPsQy7+7gWCaaHfRWXZ79xo3klVEbivDvhxdhw
	 89SdysFHiMm3Z+AAjshyCqdrWk7IZdWQV8TZon38pGD4OG3hjDhq6u6poSmIV/EYSdzGf
	 cBW1NsXXJfwNnTVnDdKP4kLAvY2E7/MHlEX9t6sgN8HI43jJLlv/rs0cuNWkPgoTZTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=w0RohEltw9HbNKzo9BiV6X0RN8dUzCi1tV5PCqnZfUk=;
	b=WzuF533N00N2kOaodzOV3oWMyEtbUDZDz73GPkVbBhqRltPA8Wygi0QkBks1eI1vB5TM
	 2Q4qf0rdan2Aln1NJJLOUlrQ7EUbbLkdYbwTHenA/mNPREmgiTzvubIq254YF3fFDpgby
	 g97M9cfwVpc0C6cMZMgLLp3c9ElNFoODnfEINKyd0oHnNR8NMgGCqg7s7RFN8+G0ln8cj
	 enWSi1o6t3T7cf/nsVJa0T47KbJmiyWglhWLGgzS/L3i+TTBkczofPJu0qs4i4LxBHKSM
	 b0Bpl5smy59+mHUeb2fcCaJ99kqroDBysereAWuHnqeSMv3Lq6+uPvZXAk76nY4/SDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gsdx4iHt;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89BAC606A322
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 01:36:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89BAC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gsdx4iHt
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce12f7fb764so201842a12.2
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 17:36:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796434571; x=1797039371; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w0RohEltw9HbNKzo9BiV6X0RN8dUzCi1tV5PCqnZfUk=;
        b=gsdx4iHt1wm1UnkpgbJLV+YVtzLDc04Ba1ZgWxVEaiwrGBdGg85Fdf0DgV7fUB5rkL
         EDVOs/RL85tLRaPRBsJLtcivCu9QyEJPopd4MS+azcgwGl8uQfmlgljwm5PsLXpcfQWO
         4HkME7ggsSciSbTAD6/4Xql+gFycacFGpkJcL3RiGxDQMlnkY+BQj9BuBZq4BGDKEWgv
         gWnmv1ksjR/RtmUa9oGCxc62jdvhHaeRxZ7RESb7YHxFXq5bQcGxTbDT82b3RJI47Vd7
         oS7VKMvLSXHh/mSVn9TEgl+lLC/5hvg2wpNxaq/hdCzOvcacZ8qK7Qn600nfRQRf85iD
         7lAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796434571; x=1797039371;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w0RohEltw9HbNKzo9BiV6X0RN8dUzCi1tV5PCqnZfUk=;
        b=v61Dy5GXjivy2FXToX/PZBf7y7D/D5bOIJ4o4qK/fw4AeGX4ien5QWuvvZD4sxKDaZ
         P3qFmwtHho2Oas/4JtVs/DjogyWd+VCapN2CQpEVDG5BqlqZgktcQWJOOKQjVmXvGH/7
         0fPrRZp10lyeLYaC82SPS73ygt+4Lae6FJkf+DU9bL2MqP928fM0aKXUH7vXW2PtNZ+Q
         oWvUssVCLJsz/edXKxF+RDIyf85M2s/tOt90+gOExNCTrNoNPFllof5lFbUuCFhOKtbc
         zoS3CSztX1dFU1PbwFtVgdKCV2TaDeyHfABdo3ynI1wEFQVszccIAti/Bk04+XCV/p7e
         dKdA==
X-Forwarded-Encrypted: i=1; AL+hErGsurzui+xxIwamKwDGjSxXrxeHkBXtlvZK3cKoCg5fqEbED2Vmz8n9hKSBE92guCM7UZ1aKQ0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Bm7tGITzQuiUAWofQAL6x5JK/lxwJutTeIgNxwfoSxynvL0kQ
	ex8RPOVaoDvghz2b6LHVrYSwhBIAnNg/QdpnWgZm8nAx9nUlXSFbeiGP
X-Gm-Gg: AZFdTZeMUjHPlqxvkOrcqwdg4gTnewyUZaRsKp12tECE5CjAhIRMSha6bqyRPulXkBK
	MmN/n5iJGoWSaYZkBlBjHPoNFJnZsF7/9MEIcGM1eA8YYhdtTXehzRYBVV8NMeDdoEPi8KtzbK8
	iM74lzaD0Z4VOju/ElyYINtvYaYp5u8VmjZVXbF+CiVZ8yIt9QYPolDpLETqu25C3D9gQDdZK0Q
	eTjla//SN86E5wR+98TiIDjFHgVXQwMv3i7AOA0SBJWl2Za6VA2X61z5ruH9TabdpePxuhiE+nr
	xaPN/v5uAhDro0QSFD88xnr6fa0S+HzXEAGvoEpz0/7S8z8Z5nfPZLs5nwEvd8vX61XNJLzji5w
	G+x4SpyEwIdrP7/+g0Qb/nQwpZN/8CeQI1Uey2BXfmMh5LvLAT6a1eZ2SLU5YdZgXuxTxpZqtuB
	eGDX9am+iuc83hKbQ6QJCB6GCgrYEOnkFLnUwjoNyjgWHAoEyiXI9WdiWH8J6r/U5/SA/3im5nL
	QmV2d6er8SLk8AUGRTiFT2LUxMBYvQJaXfLrLyfMj1NX8cxYTMysFSnjFeNtI1xKg/V8q9vGgUO
	tXvO+7nvStwt7MY0/ZaA9PIiJjtKjX0Xg3oO/xtb30Oc3Kkun9ygT5H/2n5qnRpgD+f0ZVN1uCI
	oVrPFFFD/das/KzT1liPEQT+dgxDlp77cDs0=
X-Received: by 2002:a05:6a21:a87:b0:3fb:6e73:ce4e with SMTP id adf61e73a8af0-41561431985mr3648818637.23.1796434570548;
        Fri, 04 Dec 2026 17:36:10 -0800 (PST)
Received: from localhost ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237b8355sm2209283a12.18.2026.12.04.17.36.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 17:36:10 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 01:36:09 +0000
Message-Id: <DNCEWOBJTPJF.3VGK5DRAMAV1N@gmail.com>
Cc: <bpf@vger.kernel.org>, <netdev@vger.kernel.org>, <daniel@iogearbox.net>,
 <martin.lau@linux.dev>, <edumazet@kernel.org>, <ncardwell@google.com>,
 <kuniyu@google.com>, <jiayuan.chen@linux.dev>
Subject: Re: [PATCH bpf v2 0/3] tcp, bpf: fix CA state on open and the
 TCP_CONGESTION name check
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Paul Moses" <p@1g4.org>
In-Reply-To: <0qI4bliEJoe1Gzuxoccq94xz28S015yDsjw2nfkjEAyABbd6OQ3d8MEGJ5WX6zuDQhbfOH2IxT36YERbqvYrlYwHeaRGXNsWeurXQahMGH0=@1g4.org>
References: <cover.1796374535.git.p@1g4.org> <DNC9500T7CFW.33DZ9BCBYWA12@gmail.com> <0qI4bliEJoe1Gzuxoccq94xz28S015yDsjw2nfkjEAyABbd6OQ3d8MEGJ5WX6zuDQhbfOH2IxT36YERbqvYrlYwHeaRGXNsWeurXQahMGH0=@1g4.org>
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

On Fri, Dec 04, 2026 at 01:26 PM Paul Moses <p@1g4.org> wrote:
> Sorry, I should have been more clear why it's needed.
>
> 1. Listener selects ca_noswitch → listener owns the only struct_ops map reference.
> 2. Link and map fd are closed.
> 3. Child inherits icsk_ca_ops = ca_noswitch but takes no reference.
> 4. LSM hook switches child to cubic → tcp_cleanup_congestion_control() drops the
>    listener’s map reference.
> 5. Map is freed.
> 6. Listener close touches the dangling icsk_ca_ops

That's the bug that [2] fixes. Its commit log has it:
"TCP_CONGESTION: puts icsk->icsk_ca_ops, which the child holds no
reference on."
The put in step 4 happens in inet_csk_clone_lock(), before
tcp_ca_openreq_child() runs.
Patch 2 writes icsk_ca_initialized and icsk_ca_priv only.
It doesn't get or put icsk_ca_ops.
Steps 1-6 are the same with and without patch 2.
So [2] is needed on its own. Patch 2 still doesn't depend on it.

Pls drop the "Backport prereq" note from patch 2 when you resend.
