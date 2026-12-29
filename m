Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798529140;
	b=dEzFwc7oXMp6DXasqXdwOGksOf5WhW9CnMz3aRJQbhenyCv8YTrXM3PJtiKZWkUQIfm7
	 sRY0j5NSpoGfI4HDR9ujSAlOSkKdeC6gH8is42IsI3sese6+tHLITg9M7PRKJogjxC54p
	 VmQFzgqDBtWrqj9V/zdpcu0/Zlq9IY993bYp4eIB8R/LHVEiNRpJ1Jq3A2QWp4r+WQjLE
	 eGlK3bpTQDPgB/CJcFxq5a4hCyWUPi3XoUYRCejygg+gcAE42F+TAFhcfIsmS95Vlhtx/
	 Jf39hwTxo1EC5rZzcldtdCLM51NzVX6YwSvRH/VWsUrzs5YnhWH4VGZRxRxD8Rb9LRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529140;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=qk0b/TEYbB6TElPEC8nD/TNTVQcuV+3HYPcvfO/+NTBhqzVa9vW5EVJDAQAiQInVfgGW
	 elIr/P2IBn8kTUBhTK4Ihsh1VrjdCHFwpbojMKpE2hw7Znlor3jyuaSn5i7cFJpz2pe0z
	 xoeQdIJ2rq81nVBRTllp+XTiucrDt3Wjgk0LCE/47vQjrvk4fdkY8owimjHp+okHi7YkN
	 iSSYC1jJzEiSmggSucCNpM79U37i8zH6xqbj9eMVS6FUbW/s1jMnz1ag2EARb9OH0WKlN
	 VT5uFGsePJw3FJXAvwiFKCZM3q9w1APGfHZZGM8cBuJPwR250GLALo5bGdE2pOKirIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzwdEqEy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F3F606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 07:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzwdEqEy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 590061F000DA;
	Tue, 29 Dec 2026 07:25:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798529139;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AzwdEqEyZnka+o4M3TkygmRgdgcD2Mp15nSTNP/aBBrwzqv0HrCRpCT1XnkikoeSc
	 ZtBEPhDbAG08ixB0fDO9nvhnkq8HRPOswm78q3PdcFRyJ4oawjeHQAl+ImGp6qLORL
	 B5a2/7RSJoiqKz+O7aQgEaWu9qREgONGoZyZW12mksL614CY3Wvf0SBkTfAq76Wkcy
	 VKM5iGIhBO1y+YnonmQ1/IaJxn66NRqwemZxOWuRpQiOoSAQ6cIySbP4NtXRlrt8a3
	 BX9r9/7Wm7cCelR+zGh5yTtmFe/SS0JxGHQkkXZALn7lw0W/ZPiKeDCXxI5I0o1Vdi
	 6apWgL0cSfHqQ==
From: netdev-bot+sinfo@kernel.org
To: Binbin Deng <18983559317@163.com>
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org
Subject: 
 Re: [PATCH net v2] i40e: Take mac_filter_hash_lock in debugfs vsi dump
Date: Tue, 29 Dec 2026 07:25:38 +0000
Message-ID: <179852913886.3287.7694100862797239846@kernel.org>
In-Reply-To: <20261229072159.387078-1-18983559317@163.com>
References: <20261229072159.387078-1-18983559317@163.com>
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
