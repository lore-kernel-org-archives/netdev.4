Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113729;
	b=PZldZOja1YqfpKQG5igLIaOWEV2lvnKN0iT9MJIl0MFoLkOXfqMlSrQrobG01tyhghGC
	 mA1nvMHkVkrLLwgAabCWCAKbvCpEiONmIzNdJdwWRI3Nhh32CxtumUfE59p4f4Oulh5SS
	 P57HC8CIPCp16Bct2pyBQtAGK5Pfhp7Fn4MDybl1uWax5XlqYOLRO2d0q0pU6O9Cp07/8
	 AzCdPW3KNVdusR3BkPS4s0njnErUhJj0x5P+xff8Q9Gb+8TD8LGz3f4llFvmVeHTdqkhh
	 vQTmg/9OqyW+AFPQuTbfIRxn3XuiFAtIY4UIqBfIWBcDrGsBdYRDyrKSJu02emNCifA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113729;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=s9F4q6ypBgdnrMVgS6C3liToSzG4ditXll+ARLearX++ACEZiyMfKWbSxsmG+c5nN8q4
	 LXvPy6OP2dsNW/hCwlCApd+vVC/AlfgWnNHptjtPQSCbvZwU6ocbVXWjW4wyzDfk+JLsT
	 MVUOCZpfgu03mRZFOgeKK0qh8pb8Eka0b7KT8mN4gSbg6EuRHAcJZAmE8HzZfrpNzmb4n
	 RxppqhWXGApxmg3fZ2B45q8ehmE1VwmI5meexWLpePCRFwsbzpwrMBTu31oQM337+S5io
	 DckV7l/wRVJJY83nwB7corKQpvHGfIYvtkW5s/Q/RvHwVp9wwmqzd1SS9EaQyT3D5Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V83EqTtX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56209606A31A
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 08:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V83EqTtX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43FFC1F0092A;
	Tue,  1 Dec 2026 08:28:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796113728;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V83EqTtXFyE1ZMac1smq0y0FkYE8+hckuraZX9C4lVxTx7UUJyOMU9pgkY9bB1r/T
	 nJZIxXHKWb8nmPhM3mgllldlkxD8Q8VFcnD5U0GjOrLZCx2OM96mknig8i2U/xYgeM
	 rLGw8Mg0OwlX8hn8U8D1g9iCFgJE/141t14/NDPM243aQajdk6N7G1zbz94qRoPRIM
	 33bEqnoEjpCZqIB6OEKg9eLgXyRRA2tTR+oMGbK7WKA0Rvw3upI11fFCsjKngpU5lt
	 VLoitziigp15bmimY0VXYgjgM4elfzAPiB3yohwglRu0OjVxOQO+N0W93t+YotOMCM
	 prbhOb3ZKKyYw==
From: netdev-bot+sinfo@kernel.org
To: lirongqing <lirongqing@baidu.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Dave Ertman <david.m.ertman@intel.com>,
 Daniel Machon <daniel.machon@microchip.com>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH net] ice: Fix uninitialized ndlist in ice_lag_rebuild()
Date: Tue, 01 Dec 2026 08:28:47 +0000
Message-ID: <179611372777.3305.14460916534844535223@kernel.org>
In-Reply-To: <20261201082402.2986-1-lirongqing@baidu.com>
References: <20261201082402.2986-1-lirongqing@baidu.com>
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
