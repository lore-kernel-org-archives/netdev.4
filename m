Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798356880;
	b=u2yDY9oPlr1X2wD0Ky7LQ9orX5NSbm1txkv0D9t8X0vfS6nYo0yqrV8O05DxX/uXiwKc
	 uBE9ZWVASmYmWnaIe5QljlG8cFOL3QQsOmxfRkV+odEAuZeLDidHGd48jPJJnFIn4D4o7
	 dn0QQzM5rJZ9m8CcWJiDKWQtpXXSPik/KNYPiEJZoljd7LU4CboQlb31gTpobq3uU/BLR
	 tZgQlG3RsgVNoeF8jkGWuYN7+uHusW8K6UuTBr3hcl6F4hGiTlDltF4+Yygj1fuFEaEFA
	 0HeWITM5TK0Ai52kHA6oCeArlyA4DBUQXl7A4KKt3OVZejba5so5rHBCUhz4bQbJOjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798356880;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	b=1u8Qp7NogPinuFQronJdkL0QU8Ax+UlqlrnGhNA1JADggHU2blqc/5pW9/7mFygo/wpM
	 ojLMgO/f4n43UIlHY22znphKfObmB1hmrBTBx6J0Pq4aJTpCKOR5omN6B7z1OV4vQ2lrs
	 Mc1olyE+yutF6zmJZMTP5UkuaF+EDMqMKyekpsrWxC0XFB0pkIrriCHNqxGT+kfDYwhCg
	 RfPXe5NAXXLvq4Leif/TWhRbJPv8nytYP6x8FRhva6IKdr5nomcqRL1WIjPYfKd01c9av
	 0hSR5B/ONi2c+YGYNy/0P8AD9z6+3MxiX9ZTlyTmh9PqHJdhcnve7/37VjgNW9/E/Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwnWkHSG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 763C0606A31F
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 07:34:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OwnWkHSG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D4C41F000D9;
	Sun, 27 Dec 2026 07:34:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798356880;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OwnWkHSGbzuq8Fl8zVsrRkr5xIoUVIDl6wqon/CqPx7LBqAKojb3KwIfNtMOb3mDb
	 mB0+rtGnmlfY0p8JBoISyiB1nKO7UjdZw9Smxd3AY3EiAdcIuI4Xrt8b9lXKMdrz0D
	 0ICHqfSNwz54HtOyP504np918JLXwgs0NkezrcuxW59m5whH+MdpFPLuGNeFMlp20T
	 Rs/A9iPu/Y689wJVv2lkgEdk6p4FKrS162unF07Rf0Bjc4HTIprHKahSTaRoAmF8jv
	 CyEKGOQB3amOkKRJNHu2/CvYrJHHY0a1C+/s7qEiHU0klg+j2p99eMJOAuNkVhCqTK
	 xEkxix2TrGUqA==
From: netdev-bot+sinfo@kernel.org
To: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: netdev@vger.kernel.org, Vladimir Oltean <vladimir.oltean@nxp.com>,
 UNGLinuxDriver@microchip.com, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Subject: 
 Re: [PATCH net] net: mscc: ocelot: unlink MDB entries before freeing them
Date: Sun, 27 Dec 2026 07:34:39 +0000
Message-ID: <179835687918.3287.5938968286300257981@kernel.org>
In-Reply-To: <20261227.bug36.7bce56de86093b18@jaeyeong.cc>
References: <20261227.bug36.7bce56de86093b18@jaeyeong.cc>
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
