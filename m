Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798293137;
	b=ss0hWreduBHJLuMJK2gn86tprV7AMENTDNwTy772IrE5JW0zDC5FrbClmU8YXkwTxLp2
	 jR/XDZ2anGZpR8p2au4x+gRxQ4yL23PIjBYAdAfMEU7w8ElX2TvXFNkJrTkcoWdPaYvVz
	 Oys4ZsVe/XhlHC+Up2GSw4X2lFqlBkIQfSwOoMwvQAyS/JJi9UVsr8pXFP+Zzunr67DNK
	 i+JG83Rw1eA/Ge1AYFkuO0B1/vZeB41QAWQxZYuT9eU3E7/IxLkkO1bGGBW1OOh6aYbYz
	 voYn3E+k8EJswse80mlszbjVf5kZAO/tLMhxHcF7HS+xdG/yUe04h9rGwMKyPuxryjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=R7+qwT98nZFBfYMiCZ5NIoY0roxH7oaGKuU/YrMkHKk=;
	b=07gPtWsWy4udDz16q+vJCEsGKu4bcjTkRBcJyEkFdIrCHGDaEvmQCg0DtkueNZIsMiQB
	 vNmgqEAgeNMXC/5kuiz3jI2iGdAAY0gFmE7DZj1Xi/irz+1VXEGt2eq/r0uz9bca8wzZJ
	 RnBxw8jhlZvrROc6Acvqp/w1i0Hyfo5vxd77VdPm+lbkHJRHWXjS1p/I9T4YQSMdEACVM
	 WmXqZrW/zlXcZsK8OqQfpR6AtuZEabzRiKSLbeCI3LNbE6qJTKnAlECkt4foBJrd0vF1W
	 J/pPtrrq8dTwJGTvnZwCc2UZQRCw4kJ88vdV/XJWn1t4pcJb040uMgV3f7Rp+5foOKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tXX7870l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C05606A31A
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 13:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5C05606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tXX7870l
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1d1abd4ecfdso2293605c88.1
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 05:52:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798293136; cv=none;
        d=google.com; s=arc-20260327;
        b=FCtmfWJNR/vru3+8fRysOvbpB7+5P5aQe5/0lpSnlNDBZZhufXeZe5N0QHCMPpPkna
         eZSyEAqUuVnsY04wEMM8PilJt+TGFdvrFUoRxrGiQBEHQRgcDp+N/PreAZQ92McxyumI
         JJjtLgTP6xhwGsBje0UX7MBJgkM2uZAIaJhKFE/H3uhBxpK9vAAJOOWa9gWZ7BGT5wZX
         xbdNqaa7iOL7zEUx25z0e/jAkPo2hgSkT5BbplbP7uQolFriVsqx24cnJqK4DOBsXt7v
         4xqjxg6BMocAAZbYjfR84V2LTZ1qD6gv4ftWuhoTQAGe8PHp/0BJXWXGqFoG2Lmo+GZY
         4o/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=R7+qwT98nZFBfYMiCZ5NIoY0roxH7oaGKuU/YrMkHKk=;
        fh=MR/N7QV2IkiBpCFXUa48Ad/50tbfjEkbVpQNX8d9Ewc=;
        b=eHrsSqIYkeux+x/LXhn4WjwVL4iOE0F/wgrkCP3fyIV41ylAUbZkJ//HsuzAILLqSo
         kbR+auNtFEF52/qnMcYibJEYdy46cmFJFfvMHGGLALCQg27OY8HKKNp3U7SAr/0MMdEm
         hklicblY/3cZ3VtpyDgd6c8Xbul8HMX9A7mCFbkJRYENg4zxhQSaYXmqKp9ZsshRgDeb
         IM6h9x+s/l/+djZCnniqRsZefY464IFtiFLN1HROB82GlGBsmwLeA9iXgmsGMIoxmsJK
         4j0BNzFyd5smvSOhAxE6FJrqwZfvB83lnCMuVuxyGxzNWeviph9EJVoKesvzQ1PzzAH8
         NkMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798293136; x=1798897936; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R7+qwT98nZFBfYMiCZ5NIoY0roxH7oaGKuU/YrMkHKk=;
        b=tXX7870lRBMJUNWN5h0umud2o+EG57ryOQtCuJeCafXtuXQVa+5V0SIpB93bPe2kQl
         xs46mWro00NR/VIVXXDRNsRztBeUgK6GS+nV/wefsUf8fnOHMwGa624K56PzF5BeVF9C
         i0PUQXGlonxDSyNPCxuzZjDMXUPYBlI582oSnctbkwq7b9FqNVjJ4FXG6LWpWJECbXOA
         F6a0BIITH6rc/qzUx5xmBXeK0uMimvUZGjVCaA1gC3sueMW0tjEYqGj+J8hSG6g/Vl+Q
         CHNw0tRlx6vbKVEFbQyzHXZB+cNU2tJRBxL6I9wNYX3P6K5reJWeIIlbytktv1h/WNe5
         ZWig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798293136; x=1798897936;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=R7+qwT98nZFBfYMiCZ5NIoY0roxH7oaGKuU/YrMkHKk=;
        b=fZ5tC9PniCr4KoyNQkvci0q4EnbjGrhfZsrHH6teE5mYzZmFwmtpkpESywEm6DcPw+
         lhpjaHhXXEezV/MXS8pUiZxTv7YUIfMSLAbdBHdawzO1RqUIV9IwHCTd1U/9KUrcV9gi
         1WhI4PafCFsBTJFTGUqOU7qq232x5VtWnu0YosdKPYRNfyurhik7c80eFcFF5HU2WZ/J
         DBmKrWVuNNtRiAzSr4m2x6wsIv1c7ouL7VKaaC3t46jfRswe/c0SyJ2AJ183nWwYoAWV
         reA53LBR+5JRzFEd6eHeEgRCCfVbGzQouDIldWWNn1YAOUNH4bq9lpLSTWqh0fH7W6GQ
         IkFA==
X-Gm-Message-State: AB4q+uHUKcYYGUQrXlpr/gL0bgiMKlAfv9nFN5sf3RSfxkbA2YZjOwpN
	OTx4PFUYrSqLhOUR29tVnynSlNpWNBLHpoRIXAWKXGhN71p33LlOX7hL/sarBG7b0fkSKzQmwAV
	v7PqHfbZ4r1k/bhmI325YYbgQY/KSDL4=
X-Gm-Gg: AZFdTZe2AI8AAqTYqcLp1d72QGvJU9A92TtY4SuTyTd5GMtAyFsH5dBoeUNOyVesjIy
	+NCMN5mveS5WGsbd49MXqW7IH/YbuOKp1sLXZAdx3ZwcPw6KsOBlO9WWlRoySqldgFB6K8SJrhI
	ONm4V2gOTQceBtAIQBD1lizWclNizsOPEfByVESWogDIxvOdoCueuUjogHCvaXxII98DG8b/rx3
	f0hfg7+1BX5O7h+YDBrcURKq03HGD3rJWxe28Riq/nuo0Kf8WkqxWsAxyFnLDQVwAdKIeg+7taS
	9xxiSOh99ARR1qJFevFuGaHm1M/R5B1KgUoYd/QRfMef6dXgwHbM4w+GA3/P2JPtXHY4Ff/eoNv
	YVCRAe1/Tld3G2gcR8725/xXe6Ck7lu45iePRtfIck9luvVB5Hf1nBxXeda5xFqJJ/bvG/N2jkr
	PHNNQ4wA1rRbb0wX4mGAeyX/Zn2ikR02ZaNXYGIBRilK3Mx6koYPfAvHDoTRM1JECri+whLg9oi
	sM=
X-Received: by 2002:a05:701b:4651:20b0:1c5:ee0e:cf12 with SMTP id
 a92af1059eb24-1c9b78e390emr13698409c88.24.1798293135525; Sat, 26 Dec 2026
 05:52:15 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179803980243.2731582.16893190841696331558@gmail.com> <370d9094-92b0-4440-aa47-92ca7c652d79@linux.dev>
In-Reply-To: <370d9094-92b0-4440-aa47-92ca7c652d79@linux.dev>
From: Asterios P <asteriosp98721@gmail.com>
Date: Sat, 26 Dec 2026 15:52:02 +0200
X-Gm-Features: Aa3M54qMDR4yvkdfx7RJNgGyBHxkDrJp0U6bAffzM375OaayqQACmMx9SqWBWN4
Message-ID: <CAFG6xRYQZmsyk-vVhy4+L+qOivCP-HKof5aoaAQsctxUQfWV2g@mail.gmail.com>
Subject: Re: [PATCH net] sock_diag: add missing netlink_ns_capable() check for SOCK_DESTROY
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: netdev@vger.kernel.org, edumazet@kernel.org, kuniyu@google.com, 
	pabeni@redhat.com, willemb@google.com, davem@davemloft.net, kuba@kernel.org, 
	horms@kernel.org, ncardwell@google.com
Content-Type: text/plain; charset="UTF-8"

> nit: Using netlink_net_capable(skb, cap) is simpler.

Thanks for the review, I did this in v2:
https://lore.kernel.org/netdev/179812661787.534350.11514455391684247176@gmail.com/

pw-bot: changes-requested
