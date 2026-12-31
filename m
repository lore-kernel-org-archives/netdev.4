Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693825;
	b=MgKZ6VRHy35AbmSbh7H1mk01elmxS5/Ho/IB2PSpk5Co8Yhge2tbLujd1tFucj2yekjt
	 dNO7WnPvmtssZlQvIK9ZJNiBDjy1ALbk4mm/yg1j4jkzq8iHp1u9CMQZgabrvhFPrftTi
	 5jFf92seWfBUfkmgkRo441NYIHkjRm0Jw7gb0YMKI0UciPCOizRpfempb8z0yK4bayrIZ
	 cBAnFNGOsdxDv7RgnDznvq8lx8SRJIMswmfolmyD6k/cRDuwQByt36wVReIdFAE+55UXv
	 hkGsFQpFjF8gvM/5k/KRV6AHTpKqC4xFzuXjL/4oWRofF280poDXjl1vNRded++iCfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693825;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	b=JXsClJxtRgXTzPn+LUvt+fh8p5iMTN5ljOcEg3xotTQ3A2paex8yhhd1evcqubDgf5jo
	 53dD55iSQP2PJfguToBPqvM0inXE0/kb+z2qnXkZnsmh7MG6el6v2iYsvqwdxPKUhQtUg
	 DV9Pvwz57aRfIK51h81ITmmg5XsGwbB87Sc+KC1tagobn/qdW47H/3zNgPGK0wh1VqP8Z
	 c3e/lj2o/051deOTiq46aXhHj3JZIQAtB8QEDJqH7ciXtla9T8FWEdtvKblSNKOIgodiy
	 mv3XYYO2gqLp+EhrDWxMICynjs8ITfw1XTGD0st7dCkW/ktSFcvJDVit0hE1APKtFVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T0qslkkN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11F59606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 05:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T0qslkkN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CB6F1F000DA;
	Thu, 31 Dec 2026 05:10:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798693824;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T0qslkkNqTXX26IxWmguPEv90096W1u/hzKEEDggPNWMGmYpp/TuMODg9TTYu+myp
	 tTaIuFZjbdOcQ6zryt6uRmPUmVDbVu4G8Y1/IyZa2qo/n5J6T1xCczW9vL/Z69gNMp
	 BUuhihe+F94240jSCOPeBIyEKyzM3yp5TIQ0RBViCvwR1KbrJWX0M+SaF45Em0QMgl
	 mK9flcMsUkSMZd8GMHlHwXgMt8U6speOXymkIfPHNFMbqD80u1po5L9V3+uh0pZWm0
	 o5ql6L7LCvAi5wTPpc/aYV4z7fz9PRpHNEwKWsCXTfEDi1tXIHiUVFS1lOk7JuqR3F
	 rxMmsgbfxJmZA==
From: netdev-bot+sinfo@kernel.org
To: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Subject: Re: [PATCH net v2] ice: identify the eswitch bridge by its net_device
Date: Thu, 31 Dec 2026 05:10:23 +0000
Message-ID: <179869382363.3287.7093314743148017495@kernel.org>
In-Reply-To: <20261231.bug111.v2.signoff.c9cfbdb65dc6e0df@jaeyeong.cc>
References: <20261227.bug111.29bea53652b66aca@jaeyeong.cc>
 <20261231.bug111.v2.signoff.c9cfbdb65dc6e0df@jaeyeong.cc>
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
