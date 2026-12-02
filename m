Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204896;
	b=0sub4fI3YLxhGFvmU+hccruQvRxyMNUaMv0DcOQHCdf8qZMWf8O0FP1dGG2ut26Ee3ak
	 pM3FxWnJhQUjxe0oTJrNY0RNOBOIKbeDkCmlSKffNCOVcveUXtqyJsy9Jqf+48DsfJFsP
	 +oQXWRfkjezCWmEvcUSmhtnypKNaKiX8cWTxpgWW40Qxbalxq3bWz+MRaauOjqtz418M7
	 QQgpzVRiAQhiVzu7BmGm7ldSBhK3zx25k5+Owg67DgWsMpm77JxKJ8XPP20L3wbjFtDD2
	 Dyk5HH/l8Z/7lgUl/y8RPerEEnLv08Webwapv283ntWh8adwhpC73GMpPRReFyXzn/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204896;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	b=H+iSwMU1ey0ZxA+YBqimO8kJr3ZUpM5P+UXTIQAfuGTFQeTD+1LGVFD3Nfvhd28joXaS
	 5PHgbzMeL3GMtR4kZgR26Rbd8ptW050z5AUjKQL5XHsupZMDfoPqLlzakZt2MHwgjNKFl
	 B+VLgFG5MThOwC20+XUQI38CUrd6k1rJKPdsgm57VIsCUEhsUVypXoJgBin7ki01ykS/w
	 bJoTWiReLuqUn0efxeFpCVR2+0mSn9ux/84XicBCc8+wo9i1yFPfkkRqCOOcOExHx1zsh
	 gMMMZGZRlYOVhSElPIP03JLSyG/SoRqlUN1KxuKmtQ6OlsaUFw6a7EWk7/PQ8YRc8nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZoNsbBrq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B6D606A322
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 09:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZoNsbBrq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64EEE1F00927;
	Wed,  2 Dec 2026 09:48:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796204895;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZoNsbBrqUIYPMvmQpNrWeo/QH08C2Cc6hjPnZY8vWQG+iIgRcRseQ84Yeo//WRoHc
	 PrV0AKMGax0SFiJw374K5ZDAtAIDy0OEnf8Ey05XyaeIeGkRdYLDlj5SV/o7iRlT/J
	 K7d3fYVLj2ePDaxVl/08IXQXC3zZHk2cX0aKJjnnEtnJcIcw+GGB6CukBQyEHP4EL1
	 JGVt5PlrDsoakFeHohStLE9F+GI06u0ow2xfVsR3kgFeDauU7YLlUMilxUbd638nPX
	 bi8npYOmSuVl73G2xJWoKfXC+n/S1HSG+8aev8xpFF57ez9kmPzb+YFpFRmx1TkVbU
	 5N1qvYrrGrX9A==
From: netdev-bot+sinfo@kernel.org
To: Mengyuan Lou <mengyuanlou@net-swift.com>
Cc: netdev@vger.kernel.org, jiawenwu@trustnetic.com,
 duanqiangwen@net-swift.com, linglingzhang@net-swift.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com
Subject: Re: [PATCH net] net: libwx: determine the device role without
 pci_dev::is_virtfn
Date: Wed, 02 Dec 2026 09:48:14 +0000
Message-ID: <179620489491.3305.260604929573076953@kernel.org>
In-Reply-To: <20261202094451.68743-1-mengyuanlou@net-swift.com>
References: <20261202094451.68743-1-mengyuanlou@net-swift.com>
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
