Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239870;
	b=A2hpKSL8m4qLPtrjjFjBTnFN6d2AMjOSFzRYPLpXezKLDaIBCo/B205cnVgvCv8bpUjI
	 Ll3WmBSkGcKS0p6Ml0gu5AHfyk3F68AYsN0racL/qeCEcQGORU5/U7e2zcS0jm7pV8Bdx
	 FLFXk6hhw2n/zUzTtFrwYeVlm/WA8FL8+ztoktcewVgWyGMTrM/+c3TicFTyfZVT2y7Ls
	 PjFXgUcpRw5oQyxn7GCkNpZnDVl+hM9Hvrh0L267qX3RjVmaKpYwijeOACQAxb41W2ckC
	 FEyGF0ywwNTex53CCr0iwdYbHa3WAWMoLlmWLoqp10H0QoT0vEhvYDBvKVjBlOUTDVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239870;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=v9/Erhg3IM/K7vOsaE/ttRiz3iNhblYYAwKQsdTgLiRC9Y2vhs0EYJe1LiJOW8b9N4aC
	 3SXwq9E+DnWnhtHFzL4wWXb0MC9s/qLt9xcHcaeegK9yOmVLxF10XEKoKeURSTr6+iPVm
	 AcBh0NItQ+355bT8/4uD/WvNpFz+IfTp9l/8aXIbo1mH9rmNfDy/a3+P6jVj//vvqtzaD
	 soCTqnVTXKKDDuimmR8oTho0/3BIQPX51uQFWAATtz9tFaLlwxEHDnbdbKdkZv2MKQbye
	 iZKNdSbjKdiuSqLtC9egvXAICLO6RBawjLtEBYZudnTX7YKonwoyrIJPFP+mTQAQPnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uj1s5Jg6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 411E6606B5AE
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 09:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uj1s5Jg6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63E6F1F01566;
	Mon, 14 Dec 2026 09:17:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239869;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Uj1s5Jg69B7l05WRzhFVxP1VJcS0IR7kiAPCsz3uOqhVliTIrNO5M2lao/dxoLmem
	 GSIqx6obLb0O1+AAKuCIjmfTliT0/mXqtSO1m/0GKXI4Yc2VJ4z/1BZ0mXqAU2xxdz
	 ynjofhqttk5WgavXmaFinNxCZga2aY/o3IIe0gdtJK3Dgby7DUDxS/u09Pj3F3X5/d
	 oI//lt3l6VRuLynt7MWDs3kquypCuTq1M82WTVlouBoJNqh/OIu3Dcp5elcpAbq8x8
	 zfsoiYXK9wLrx5pzDYyByFWILnj53bma7acfOTiPlpYHMpfXmcUpmUpuk2O+egif/L
	 0zjQHldg1ixvQ==
From: netdev-bot+sinfo@kernel.org
To: Yunzhi Ke <1578597627@qq.com>
Cc: andrea.mayer@uniroma2.it, netdev@vger.kernel.org, dsahern@kernel.org,
 idosch@nvidia.com
Subject: 
 Re: [PATCH net 0/2] ipv6: sr: fix RFC 8754 receiver validation for SRH HMAC
Date: Mon, 14 Dec 2026 09:17:48 +0000
Message-ID: <179723986894.3294.15171236082036519976@kernel.org>
In-Reply-To: <tencent_7B028D9CEC2D1C8B9C2602669A010947F808@qq.com>
References: <tencent_7B028D9CEC2D1C8B9C2602669A010947F808@qq.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
