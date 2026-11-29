Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795945050;
	b=J5NDbN6GmzivJzEtuDM8x37yPuKz8HvUHAdxUK31QBUUgILaSBSUBceYaGGV6yNhwq/A
	 E2RJx3kInZAXTv8gcpGFJ8TgO12kjz/5BD4ZujMyKhXFb55C0SlJDc5fQ/gO5LPCRYqlj
	 3cXcNjkww8HyDNMEvNVQqlnZZSjDy0VSteTKIUsO8XLZTgFr5ryqN3SVfBwb6b/Yb/V6G
	 I+j200PAZ8hlv0PQm1NxStSGxTWZ2LIjjs1JExMgiRTTWjJ6UjpBndC/DHDpeWfLoeumK
	 7D+E4gDOftQ+H5DlfNbAEoz/ZFtTpl/jcrQMmUa5T7Ghhxko2/q7wbB6OkUgg25zfdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795945050;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=V/3VHUIcsvFJ5rAofu6nwpQ2M0533jJeo3tay/VYBjk=;
	b=t77MqRWGIGQeU1GbR0X9Y3rHYjpkAksnQrTvMC88b8IGfSkAD79TLeIxmWtwOTY20xDX
	 VA0FQM33BcOrGf7ESHOEv8dNze7DvyvKNMSEQ22yjiosXQTHPS0z+PlZXIVs/ko7Eese3
	 0/ljHqELNRSAGvUgu0TrIfxQtG21YDNF67gkAi9/nRo1cRUFW364tCGLPwq90eP79ebAz
	 eABG/HaImQCCL6u14tOsIN0YXriyu4SS/mBIh6/RGgceQbeVFqDpID4qL3BPqa+pJu/QU
	 2ySBQEkH7fOCA31IuvuZCmfTaTiDQy41eW4112Wk9OAJZlIDNulfYy46k86Ip7quJvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lFWqvcFG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9B1606A327
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 09:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lFWqvcFG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A6E01F0089B;
	Sun, 29 Nov 2026 09:37:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795945049;
	bh=V/3VHUIcsvFJ5rAofu6nwpQ2M0533jJeo3tay/VYBjk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lFWqvcFGVBJQ08500VDpytoLg1g3JWflCRNtcX5U7NOCUUqXhCwlBxJ53YlcKhfF9
	 sE3Qycn9hoCcUzCqwL5Gmmw5hvpvDsPc7lAnw5F6Ia3b7BpQ19ehsVfqgyu+yQag48
	 JFjiDsFeIFuSJrEsaLdqKK/gP7DpulbwXIbSIGTuLnbgowBF3WlSwVeE2ZoryWUFMg
	 RruU1iWDjLUQu1p6vdkDCGDU7qsct3pAclRap3n5NVyAziaGoxXiR8xXe+jRk+8qQw
	 yv6B+q651rHuyuhjc7sZb48/q/m6Og8etzhtpUrybH9ysYvYQR5YPTj1WF3zoQyocX
	 L2eiOe3mORgqA==
Subject: Re: [PATCH v2 1/2] net: phy: motorcomm: return -ETIMEDOUT on BMCR
 reset timeout
From: netdev-bot+sashiko@kernel.org
To: mjkchengke@163.com
Cc: Frank.Sae@motor-comm.com, netdev@vger.kernel.org, andrew@lunn.ch,
 hkallweit1@gmail.com, linux@armlinux.org.uk, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com
Date: Sun, 29 Nov 2026 09:37:28 +0000
Message-ID: <179594504867.3146.1604168863152635818@kernel.org>
In-Reply-To: <20261125091638.1847020-1-mjkchengke@163.com>
References: <20261125091638.1847020-1-mjkchengke@163.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The authorship metadata does not match.

--

net: phy: motorcomm: return -ETIMEDOUT on BMCR reset timeout

This patch makes yt8521_modify_bmcr_paged() return -ETIMEDOUT when
BMCR_RESET does not clear within the 500ms wait loop. Before this change,
the last positive BMCR read value was passed back through
phy_restore_page(), so the caller treated the failed reset as a success.

> Author: ck <mjkchengke@163.com>

[ ... ]

>     Signed-off-by: chengke <mjkchengke@163.com>

[Severity: Low]
This isn't a bug, but the author name and the Signed-off-by name don't
match. The email address is the same, but the author is "ck" and the
sign-off is "chengke".

Documentation/process/submitting-patches.rst expects the From: line and
the author's Signed-off-by to agree. checkpatch.pl reports this as
FROM_SIGN_OFF_MISMATCH. Also, "ck" looks like a handle rather than a
real name.

The second patch in the series, "net: phy: motorcomm: add downshift
tunable support for YT8531S", has the same mismatch.

Could the series be resent with the same real name in the author field
and the Signed-off-by of both patches?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261125091638.1847020-1-mjkchengke%40163.com
