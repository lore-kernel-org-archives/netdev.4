Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796086709;
	b=2B2WeQHaRY9lydmC3ZMxgRWdV/75TrXY+nNbKi4lr6l1Rw5E/HjIrhs6JADIl8QnkFv9
	 VXKrTRSX6L6q6m/EP2vFRQ2E8AkLCD/1XeN9qZsr0uwrgVHuqYbtwuKBuI5LC6IRKBzI1
	 kitDIlXv4nZZBR3mbWJA4rGyqu48nXVilsIEx4lFhD1RH8aD3FOaME3ycr/FAOlwaeeOZ
	 I8Epp+DuhbVposx0EcDzfAtYVQ321e4yJDZWOXP+5tVOM15DIK/003d3UKKyU0U4Hphmt
	 ZPFsDMHJbijp/xzE3FvifdzlKzmbhiR7LwJnfFiPBEvtlw3r0HKEOwnQjukKCkLZg5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796086709;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=em/eKHar2EVvuwnvT5PZey0XRpLC5uXSiiVlNewLV4MuBzexY9gFRFcVLJfp1N+vbY6Y
	 brUJB7weeSPisK8ZuN3gWjK9TNJGE1wwRYy92iLCSvHiyhwwqTBfl0k8L1mvOaKn0YW8r
	 V5N9CdxPG9bS449wKJjEzvXeVsWExBw+QiqleiYUYBl3GWSHqY8jgNMfi1vzmxc/UuV1q
	 rZ0WTc4P3pPoe0PsuGCC9ts7EFmi+2LPDNSCC1368d4vPrd4OepqJXGsu3nfsurz+GWDu
	 yVryQ//EnYEa/MlmUpDwaJd8l6aGpMreth07Y8HIvSblHRhwcx5dJpmBe+7gZe+R6Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YaujH2oE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE20606A33C
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 00:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YaujH2oE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47C651F000C1;
	Tue,  1 Dec 2026 00:58:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796086708;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YaujH2oEj0RJvtjtaftS2tt7RsjslHRAxjL+q1j8FTW7JksLERxmRXKLvvso+QmC6
	 R9zgKeI1ClN82rJquy0aB6YdEdbscKXJZk+dtCF9OBOA73lTAtgtbiPIelLOatitKB
	 kNZrEi2zNycN3XpvL3RTlb2Pyz5CPGyvekL5MpH7RqKkTI9fa9TnNwlLOlYBCxi1Nm
	 KIAkG7dYnjqlXPv472jNUb7DhhYmbY6fFWIlu7hqm6nEzrFrq++LVGZoQF5gUVMA3s
	 chidZuXMQvG/OcZ5ulolKcX33yi8a0gvcF0ZnItbTv0WbbPNMkdBhGNatEVZ9ZkbIw
	 kXVu6y8U4fOcw==
From: netdev-bot+sinfo@kernel.org
To: Tony Nguyen <anthony.l.nguyen@intel.com>
Cc: davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, andrew+netdev@lunn.ch, netdev@vger.kernel.org,
 przemyslaw.kitszel@intel.com, maciej.machnikowski@intel.com,
 grzegorz.nitka@intel.com, jacob.e.keller@intel.com
Subject: Re: [PATCH net v2 0/3][pull request] Intel Wired LAN Driver Updates
 2026-11-25 (ice)
Date: Tue, 01 Dec 2026 00:58:27 +0000
Message-ID: <179608670781.3305.11947745062084230596@kernel.org>
In-Reply-To: <20261201005258.1323948-1-anthony.l.nguyen@intel.com>
References: <20261201005258.1323948-1-anthony.l.nguyen@intel.com>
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
