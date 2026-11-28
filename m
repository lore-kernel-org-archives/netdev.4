Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795885440;
	b=UqLi2kxhjNEcojIhXjBrO+nE1p61V8lec0Upu4JXlafgdsWPhLJKY/Zllbb9lZM8rTIe
	 TZEhk1QWvvYRHOisHJCllTbFtQsccEocAQ4GOhF3p05LX5p9G6HUCvVwF4ZQZIEQMPtxf
	 D8Xy8xaWQpcTz2Yb9uNwkC4k4GvNgWAYt9pDWU7hG56sUiROBMk5Q8oP0VXSwf8jbA7ri
	 99Q0Mvv4BY9EO1+1cX2BZZ0bif8wZ74qrnB16oKPYTG8CgvnIOkbb94ZhKOtGUpJRIGwQ
	 u5G53OycKxIH3fEtqIZmAgL9z6nakqxDTNAu5i0niLRuGlVkNnGYVmWhopPytnFE3VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795885440;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=TAnU0Y8NaHsVTXf9VGxA+EpQ3tBmfBLuQBm6jb1ZCuaKrqJyPaKI26j5HnVgeMFHZqV7
	 D3ukzeCdnjN804m7JNGnpGOmUb66V6R/4OaW70+73DbMl2vqGYjxKaDCvi8r4rrC6yloo
	 McHQ2Lk0j3ye1zcANJiM6UUTi43/S5gtBLpKtgmol86RBP83VsAbHGOOYwvTi6fa6omiW
	 GK0jfomVL3wev+y4RGQC2DqJExXAM/RehX7cZFixqEsLQ/+oCTidNA7Od6CpnFPqOFP4q
	 cyLZlR/8t/7HVjtkiMX9zzWVoNNbD/wv+o7j9Dqe5SWZhcUX6M8iGJRYBpXEH5DohwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aomHxvR1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B52606A321
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 17:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aomHxvR1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 552F51F000C1;
	Sat, 28 Nov 2026 17:03:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795885439;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aomHxvR1yRnRJLzH2pmkQzbOVJJSjxJ06KDfuZW/Aodk0xzp3hNMQE76lMFRxapG/
	 3eoLJk2YnjAcuetROcjsH9zryQc2iq4aIF2DVE/+NPFDOXUN2NK6bnURgmw0413l/h
	 +mS+sTmI3QoF6qScZyahkkUFTc2dgFdBf3beVqw71cxVDmvM4fG4gf425scw1iEHNY
	 KZc2KMP0iz7/WNYBKGrjSjdxofWz0q956s5eeejmr7BodoEFFyzNZ6kJjOzJURbFYB
	 pKZjEtmiZvhEQIXQkscIpFX50KTAo9B1AhJINfphBz/lqyfWOYsy0NTf128ulLz6uj
	 dqR4s+VNKY5yQ==
From: netdev-bot+sinfo@kernel.org
To: Yuwei Chen <2522445001@qq.com>
Cc: netdev@vger.kernel.org
Subject: Re: [PATCH net] net: ti: netcp: fix device node leak in init_slave()
Date: Sat, 28 Nov 2026 17:03:58 +0000
Message-ID: <179588543886.3294.17228955311638730970@kernel.org>
In-Reply-To: <tencent_CA5A487ACC322AD77549468D51A8AB7BDC0A@qq.com>
References: <tencent_CA5A487ACC322AD77549468D51A8AB7BDC0A@qq.com>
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

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
