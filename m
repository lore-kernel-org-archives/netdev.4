Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693809;
	b=btofiYAh7naxxdLvznBMxoKaB1ZxS6L3uloYeJ6W4QUEfQbyM4RDQkgGGbNKaItC5edc
	 kGFrFlnLDTfQ5RmRMhCA0KWGyNB71JvOrfnqehC5FdkX+h53CGDQc9keFwQYtYCqz7cH6
	 Pqi2jzKOMeR4sgmJvudYYfZJ80OX5W/6iWjEKmxOd+OHF6BJIbTW4LuOgChhP7NS3144P
	 nt8/oU/ys+bFmncOm9h9QSWMoq0QCyCThL6/H1c+RFxQEjj616AHDq4eIvGAvvZRP4wOW
	 f1NkrGgV/OXjohYjollsx2QcHe9pVpLZ9ksnfw0WZidEeIs9qhqW7RfySlzTORgMdlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693809;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	b=g2xRIXjJJ1qcWnvcMRjKBg6NHHOxUGKefw4fwWR7P4KvaeS3bktSu3UXWpxLNMYlghrf
	 QTvvTqBLOu1AipsIt4hfnC7i46kzUU85GsQc1Wnv8z8TSCcY2ISDhVLEExz/FvgPEUkB3
	 S+oqHIgnty4jIw95TQg7lg5RcgZFwxy8eeJyPt44nwnCer2JV3G7HiCYBHLcl4s//IpKS
	 zPDFnW0fgHec+GejTTfXxDWa4FXlDt24yCDec4uBAIzvGLJuk5wplD7wXsIMUtRFumWZB
	 I18Qu9X4YSwmE6gPOy8OMfp6wEjehCO230NhULMwXqJh6CrHQxEUMLUb93yRdkT5IhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XguTxTwG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3930606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 05:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XguTxTwG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B95E41F000DB;
	Thu, 31 Dec 2026 05:10:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798693809;
	bh=Ps3dmenyy5Kz+Ld8FFyPnRbKN1BblcpmGxOsdgzLlkg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XguTxTwGYvqmtuv+TOSLso0Vab3bxEYQClvw/zIEVe2L6EzWfIXuhWZOMsrGAxYWv
	 rtP92o/kLmSmK4x++WGTuSrQSiQPrTKf0yheVFdl3Mu/Zg+SNmxp7kjIPcefMeJ5Mb
	 HTUi3HxGtWDLUIAPaezBzKOl1FfLBooLh0EWZIsVByxdSuRiCtzTgH4ZZpHazZAEOP
	 aN9JLUUph1Pa5u3ZlZMFX96lYqn4yrwyNpl5qVzjb56c/6YxBIhuWCioWbeLDnV0TQ
	 /79Ms4kWfotgBjNwk2tKinht2Be6JY+rERGGRhk/Em77OnRKbI+8lSbHvLNXE2xd+0
	 S8z2ENIXGR42w==
From: netdev-bot+sinfo@kernel.org
To: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: netdev@vger.kernel.org, linux-atm-general@lists.sourceforge.net,
 Chas Williams <3chas3@gmail.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>
Subject: 
 Re: [PATCH net v2] atm: br2684: scope device name lookup to the socket netns
Date: Thu, 31 Dec 2026 05:10:08 +0000
Message-ID: <179869380834.3287.17126786127357325948@kernel.org>
In-Reply-To: <20261231.bug109.v2.signoff.c370239d248db3e9@jaeyeong.cc>
References: <20261227.bug109.0557ad9597c32ef4@jaeyeong.cc>
 <20261231.bug109.v2.signoff.c370239d248db3e9@jaeyeong.cc>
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

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
