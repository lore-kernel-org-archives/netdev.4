Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679570;
	b=TLNAKvg6VJMSuZVQlvEazmXYbVW7r5QlYf9YPdQu7Q7xhlDE+lKnZePFFyWu7UR0cPH6
	 13PlTnQeuTvE4DV/zA24ar86ZB/UFk+mMG3HxR79224/2E3tDd6ZcHdgWwHmeHcj2ruj8
	 xJCFxW0SmxvI3lftUDfEGfPIgAgGU2s/TfrB/yLdnHTb+X/XC+r5nhqh2fwU/Lu0nnW6W
	 e13vUkHmC3z0dtmtq6X6b7U/MjdsW+HUf0XmS56xleIlUfE52AJ7TZ93q/uUrTQljG6kd
	 JTsFbsfyj2wgY269A9j7uCK8GgSUCfqz251DURjL+gikSm8GTAloTtnLe14eDV62z/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1xyhbiCkacrYr5e8ZTdAfpiPtKddU6qNWC+e1fpdxiM=;
	b=oazzfUtfhBJuVPsSf0HsLAQzFCIUzypGpspxG3R2374WWBr+TcoRK8C8o32LQLFZLkVk
	 PTy5mgOs5Qt1yBCSTlLe1Le9YcOZW/EqPp+gtZyM5Eon7dT1lVkNW+cb09MyPq9z2itkV
	 vTTpC2k6+pw5YHbwMByMGty+GuhLyXUpp4b6nXyDthe3n15OiNAJj5lIYskn/W6By0m8/
	 VL9L4s39siRviyQ/370sbof84rS8i3+ElXEq4x9p23SmG6cUTs+PrUSvxCDKpLom8gUoh
	 bQICvo434pH7FkcrvXQDjJyd/dKvJNfzJUksM/2+D70O1Tcriq4/8gyb/nc/PK2A69Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="E/scKGVl";
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A5CE606A32F
	for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 11:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A5CE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=E/scKGVl
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso3591499a12.2
        for <netdev@vger.kernel.org>; Sat, 19 Dec 2026 03:26:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797679568; x=1798284368; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1xyhbiCkacrYr5e8ZTdAfpiPtKddU6qNWC+e1fpdxiM=;
        b=E/scKGVlk58eZ82j8ZXtxTzjdyENKnNgaRdrCGS8kbuAbbu3bthckbv4fAZhRh+bKa
         c/aG/nCVWwvi3sX28L5RVdVt1cCK4By8Oqjtb+8wtHvpBQqWLQRUt/BQ/hSntv3bb2wD
         1FEF6koOECVB9C/iMB6FAbtaj9pW93whFYFuWE6iW//fwdsKlfRgyLEWewPsTjtmkHeV
         4DZGyISanIR+zW2maIfTjPx0uATiPfyZl2QL9km7akh3bkK4uBEfTD2FYQbufK28+aT9
         OMvw8ar44NHK1EHqQOCbA56HhaZAxD2aJHHgeGYzkFD5cOuZg3noctFuuIq2x3o0aajj
         ZesA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679568; x=1798284368;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1xyhbiCkacrYr5e8ZTdAfpiPtKddU6qNWC+e1fpdxiM=;
        b=DFHFvVp7MErdcvT+V5KDf7Rpl6z+Lnikou6zeDN5A2tYVcXNR9BLUeYzIej0XNhFw7
         xm7/+oi8wKVrj3eVbuu8pPOtUjUUcVosBA9u4MtRJEV33NFZKPlGyOvPGU1WQ6u6n6AH
         /4ogygYfnprkz8c+v2eCjmZzMSuIfvMOvkbvMYJJJqBtFJpePBRa4lFDaQvm362m70Vf
         yowfod8HwIYsRlwGBPUQb2NpCwHhy0NNl3m0w9OtlDo0okeFXCUSfcs04xRlLn+e4OB2
         +X4MuZRBaXwxszkUQREb6JkLG086vKEbMW0myD5omzO7wrqIWhFZ+E17uJK2Q9+3u3Wr
         +mJg==
X-Forwarded-Encrypted: i=1; AL+hErF0GHMHgmUXapXWFZ9HkHbgR31B3vdI1qXk35iq/rGFfOPRuwaD9XWLXVmi2VeLmdUtxTCqo6k=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEVJEa/sHpqR7gZ7APdleigUwNO3qaleqJmgGDUNF3pgmpS/XJ
	KfnDNAmka5Kj0gH6ZnqSdd4GANRJRhDsNnazM5v0gXW6SHty/XH+9jHYDmZHqT+OJA==
X-Gm-Gg: AZFdTZc6DT0KNvB7eTPG1+NGLQZIUXx28WLqPeH77PNn6NLlwUrj+5ppLFEOM6rxQzc
	wFEf4pfPAEfeHj6GBRQIyNM86WachBfkpZLozKqszkxzjuA3VhYXDa9xgXPUgk0YBErY27AgJzx
	vaYPoET8XvS3HHyd7FAas3YWcJHNH54ciXSFvkzoI/rSA1nlJBzfDOIxWhjDZCsQYRxXQ7SE4Vk
	emq8wvUtS1edZgse0cO9Um8hMEZEv+3VOSDEFOnQTUdHTJoGzmRhJH7o8vqTLN5lD4tt996XIC3
	RXYS4oYD7PuxjnbQ5UtkffngFKDdVIyLFt35U/ogS86JEsnqm7GkvNdxZPxa1bLVD+rbc0Vwa2Y
	QzTgPON6docwlnLkkNkJP62tcKndhyltc8I7w43ctn1XUzwD8wT6DqSLQ4Vi86ShiZ3OtJShILq
	97sa8Yzc5+i7ZKiMrzVq3N0gBb5CTXR+o9fI1TVtiYg2wRN6ys4cJ8QeH9Zv2Jbyfi3Fiu6UXQW
	8CRdfDb+bTeNaF69Jy/lCUfVEpmzW5vmYDLGF7psuodKgHh8cUfYn7NL6Ghtlo6pWKUde7Z4DrZ
	60tsEHogySh7A/j9vNYSQ3CYPq+DmgBTzj6hmJQ593lC+sPMkLOhmVxhhOreWKpONViNiwhYeyy
	MiH/XQN6i+Eppk2eRQGL30l8yKzqiKmspTPwQGSV00iZfYdq7TnCj9mwo0zUOqlEZi8o4eCZTVr
	nsAL4cRN76tV+gqzsfCi035/AOzSvWmufanC5BiJ+U+nVYbnhJwFWwe61fbbElwRq3UhsP0u3kz
	1AyuWe0EKhX89wYAKVXUyl9p9vPtUstXSyH3MMtbL8D2jLt3n1XMZT4MyeDadbACu5PVNF4eIhs
	MMkdOBy0mpZMF/p89wUFKoHJaRAdjXjlAQ==
X-Received: by 2002:a05:6402:4510:b0:6ba:6fc6:b27 with SMTP id 4fb4d7f45d1cf-6ce6439d32emr593156a12.16.1797679568034;
        Sat, 19 Dec 2026 03:26:08 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.146.51])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce448267a5sm342035a12.21.2026.12.19.03.26.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:26:06 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: alexei.starovoitov@gmail.com
Cc: bpf@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	shuah@kernel.org,
	posk@google.com,
	dsahern@gmail.com,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH bpf-next 0/3] bpf: lwt: fix IPIP and forwarded tunnel GSO in bpf_lwt_push_encap()
Date: Sat, 19 Dec 2026 12:26:07 +0100
Message-ID: <20261219112607.2588251-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <DNOFZ7O5WTF0.3ST3Y93CQHXBP@gmail.com>
References: <20261218184532.1340667-1-julius@bairaktaris.de> <DNOFZ7O5WTF0.3ST3Y93CQHXBP@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri Dec 18, 2026 at 8:58 PM PST, Alexei Starovoitov wrote:
> Unless you tell me how you're using lwt_bpf in production
> and actually hit these issues... AI slop is going to be ignored.

I don't run lwt_bpf in production and did not hit these on a
deployment. 1/3 came out of a review of another series of mine, 2/3
out of testing GSO of forwarded tunnel packets in QEMU; the selftest in
3/3 is the only reproducer.

The bot reviews also show that 2/3 is wrong for fraglist GRO packets,
whose inner transport header is never set, so please drop the series.
I won't resend it without a user who needs it.

Julius
