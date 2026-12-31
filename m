Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709787;
	b=XtSNkiD7RIH6MRYl0HlYNp3FiplqcORV/41GJLopQ7gwv5soQPGcykfeM4NgKIL73oH3
	 eK6JZFcPQvnLAY/RYUdF2YxtNpkycP8nCUbgJ2Bm4Y1SHS2vswNHJVTI6Wj8HcBnKnrEI
	 Ikolo8Wcg/6xd2l36O37EyFD89HnB3puEWwk9N2imRoCYSphZfleuPujoj5iJt6v2shEe
	 oQPoMr4+WacZqI8g8TjX16bcButr7RtzJ0Q7TPjJd7lWnifIywKZq9TRJO+Od6wnFAlQV
	 wpgQY1cr6VzQ5J5CjRFE35SRAsua37mPC7KFz30Yiy2qwU/gd1N/AJjsaHkiPs3H6lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709787;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	b=N5bFbPMrq4MfYTiSHHjIC/UAoF58YaQ7Io1xAuEJwsWSXlrRq33pSs/DSKFUpplg54zi
	 XnHcCIjObIbkshqhQPpQsaL19+7YTp+iQ/9UHE92RfPNxw7mAv61FQibGTMoOBxibablk
	 v8LmYhTNyG2WWb3slvvGP51JZbANw87LF7+OBqW4cBk3Klq/+dBgmmBkfcy2fRZaoeOoi
	 Hkt/xv3Bw+xAX/8o6Z+2jYpJZsmNikblU+C7ZUyFglcISEsuCyr1A5lokAIqWu42Loko5
	 k1E2Av86ScauxrfdhjSfxLIT5YVbDWEj7nGgVJFN//veNtEUwJW2AAW/O3BBkhwDmxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=apWckaaR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A808606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 09:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=apWckaaR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0C131F000DB;
	Thu, 31 Dec 2026 09:36:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798709786;
	bh=Ld9+YyGfs/W/wYUchYl+G0tuTdeNOsMW/DqiAiz5bT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=apWckaaRpAWrPqTBiRxmV2etxeSqcUD0WuICXXlcyQRRkLdTofa3E3TIFeFnLGnEa
	 VUJXxpobcgUrrqHRw89cdAtiYiWcYBxsCKvhjezq/aBlW3mYtNAg2ZuoKoVRLxXml9
	 N7rSURMBJWmxzxt+qY8MIXAzgn9ZeIkmPTPSakEcrcKJd0P7BsmR7VyTAzWB2EwWgo
	 YFFD6C2G1g0eTmUOnbJ23N6ehUSEgQbxAAjR2bEjiAUsStZ+srFvNZdt0YDSFhwV3d
	 zMK8S87wSibp79ienZCa5EAefFWeCBxPoW6cnBQj6bnnyZjg2lNe794GSeZlx8L/Vy
	 CvSVVElaMysxw==
From: netdev-bot+sinfo@kernel.org
To: Dan Carpenter <dan@pereq.eu>
Cc: Faizal Rahim <faizal.abdul.rahim@linux.intel.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Dima Ruinskiy <dima.ruinskiy@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Chwee-Lin Choong <chwee.lin.choong@intel.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Simon Horman <horms@kernel.org>, intel-wired-lan@lists.osuosl.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH net] igc: fix double free in igc_xmit_frame_ring()
Date: Thu, 31 Dec 2026 09:36:25 +0000
Message-ID: <179870978542.3287.367219744601913448@kernel.org>
In-Reply-To: <azYhe4Qu2S9IWgFA@stanley.mountain>
References: <azYhe4Qu2S9IWgFA@stanley.mountain>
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
