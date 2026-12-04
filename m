Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414023;
	b=RBQ4dKY1n+QCQD5CnhSszGfYlzkdOQ5PPq4HD59dAV0Vi0XnUms6GpEka57SP3lELxHo
	 vbeqvDVJfE5mXKbGaMc9Z5U2ZzzkiOK+segQ/fhYoTsoS8hOqbByumGbtMKOotJH1ZgS5
	 9u3/hO15lgEepBXXhY768CUYtCG0z1bmDWn0nIastmvSUcqqqblGORVsjXIj+tM31e4ai
	 wt8GbsOx1jo2acOG+5zHdTVQepcS3s6ufpGDB26cM/1x8HDp+W7e6X2jRB1mfPKUH9uzp
	 xSLjSRXitQZHKDbIKZd7RKzOT7jMSam3FJ5u39JgkreJAD70L51F9hHho1QhpBWKBMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414023;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=KYC87V46VXlXi2W2+iNcDaH887tVbfRK2v5l3jeeY231aqTPcXCvIlWtwZgi3j0yZzmy
	 YJLJggCAaX9Vgm7ZY3fInHw0AKYLS2PiKtva4hjQIu5YaLgyS3b9QoVaQ5HTchMnDP476
	 hOT0eRIULa2Odpl6F6JN0GKQbQXRTnAM7wB+nodSVZsv4tzM+lU4ZGkIs67Vh0SNXndZa
	 r8U+SvuSiMob7OkM1RLOcRlDm5b5IB3G5BjkXwuLhugTRlyWhx1ZNdsh7HrH71oWXKEMb
	 gkQ9Z/Ff6l3Efp5jzDj4JUQz0g3aKeLyEUuw3dpGKzLpXmXOVkEkxL9Jtyx3HGj+RVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HU1lO8e0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD91606A322
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 19:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HU1lO8e0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 047F11F00A06;
	Fri,  4 Dec 2026 19:53:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796414022;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HU1lO8e07KGwkNHHJHDx8M9WXKJMG/kKALu8ptVBxFAsvUC9Jqiv7sbQgEMxmBBVO
	 ffi5aIQL/1FHwBvWssECZ2MAdDD9oaJLHzSie+7wHVvOV+4ab1ypUAYe+qbolV3Jfn
	 bkuiO2woNFnRSlUmrnHGzMVWhG1LmKBRJ8DbWep5Y3wHUkAUwzLsOYo3plDdHvgMjj
	 kvFHVyXjc1f3j4AP3ipo0aVKtZetkyvQrZDbRB4k5onD5yJEdel2YmQo/vFPl3SL0S
	 ciCpZ7caK/kCHYAYTntGJZqA8nOZa+gTU8VJ/z1pdx5PLN+e3rnTWQGVNXTKwstdYv
	 6gJRVkHlFZ1+w==
From: netdev-bot+sinfo@kernel.org
To: Tony Nguyen <anthony.l.nguyen@intel.com>
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, andrew+netdev@lunn.ch, willemb@google.com,
 netdev@vger.kernel.org, oss.patchbox@gmail.com, tianxun.ng@bytedance.com,
 luckilystar08@gmail.com, emil.s.tantilov@intel.com, richardcochran@gmail.com,
 milena.olech@intel.com, konstantin.ilichev@intel.com
Subject: Re: [PATCH net v2 0/6][pull request] Intel Wired LAN Driver Updates
 2026-11-25 (idpf)
Date: Fri, 04 Dec 2026 19:53:41 +0000
Message-ID: <179641402154.3305.4587078966169004822@kernel.org>
In-Reply-To: <20261204194642.3048406-1-anthony.l.nguyen@intel.com>
References: <20261204194642.3048406-1-anthony.l.nguyen@intel.com>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
