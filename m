Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796962427;
	b=vbRgw86UQY2SCz4RNpLsrfAN3KdmmdvyZaBFFxrqGl4GrXVZFjsq0GRZwhxOquntKMyR
	 ixb/6VdiLN2D0sv3j0GNneEfSK/9dNxx9JFywEfX7Nq2R/cHoZS77d3+Agg0MrHGbg7fQ
	 HDTKnb5qbbHMOYUi2HHRPmLoxhVvww/yJGn/HXXOOPYy0boKwqxxpedRm4zYdrQs6ZBMV
	 sLPyl7Mb7k+4bHNgznpaoRMfHaECa+NDIqmeoLieFU2pOh9/7ftZtfT1yvF/hNSpqz20I
	 8FiumxW+tDfvu4Kivy+8Ghm+DdMpjmY7NjenWr4C84Lm88w0l/5OTBxUjVEuAYIlx6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796962427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ivFaw7p53Qt0cKenMy4Gx6JJNL2X9fGVAunZMZW3G7Y=;
	b=ayjRVmSVMeVcVRIGObS6US9q4V/nPerwC5rTy9xgon+0cE0ctfK0I+TOHNRiQ6QuE6Si
	 9yVDi5Y8NH2RVh/B3/0sTza4aPNWwY84PlaBallPtBubVHQlRBwn+rXmlDwTBSd7fMjLp
	 9XMatrd+47Av0iyULJGQ4mVvKJbOK5WWaNlno7LpVEi0H9rrDBAPIZ+AHdcQdBsLnvF7M
	 VeTFxdgRy1NlNrJTuY9MAgCfMNhBO9AtKwjoeAQWtTObYAazsIBsukzwhMUB09WkVvKyK
	 5N59+BSJCRFJXiAgbr4K5Q6j5pbf68E83tG3YYMBwB3oWd1iyj01SA78f7ibd5ZfjpA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JC+L20zI;
	arc=fail smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F416D606A32D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F416D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JC+L20zI
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55e297d7a51so3173381cf.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:13:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796962426; cv=none;
        d=google.com; s=arc-20260327;
        b=Vks2fJBhn528WfMUVYIOhkzYdryt9C6lEWWhm1fCTeFR9LlDTIZc56YjDSWsFjmouV
         W+JKhbcmPKoR2Z50m8nYSKGWjVQuzQ9ypWbnNWgwvmEa/RCPvuMFORbXtV2XvaciFpBR
         8d/OPMRof2q2QgGkIlxwnEiz4MUx3ZL71sTe9wXHRnE1kIu+Z2lBGTb50ruCD1x65rT6
         EH7rivOXeqhcPgT6av/mzUnz2TxfZjNpP76uEczYWKZNjTdh7Ik9GSDbzXOP2D5Rb7nO
         TYxWWPb3ta2IwT6ctOIjTAmswiaLtHPw0qPRLqNM1NV03447aChG0TfBdn2oMAuZ4ktM
         IFUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ivFaw7p53Qt0cKenMy4Gx6JJNL2X9fGVAunZMZW3G7Y=;
        fh=cckDDWh9qGZd0Pm6VICdbbbQjjOuYYiqZs0Nrwv8NM0=;
        b=XlNAP+uslSoLveZiVjKxnglFyyocGfc1xQR5LuVNEtyNOieOm61Anz2+/7DBpZ8zrw
         yMLG1EJhQor8QKn0fQPBBI2e+WyWPCCu+t0HhowpkCcEzqj3HbukuMfsGsVXJslZsmBp
         HtJLep30UcgxCX/W6Vj/ArSD8CtbJGns1hlN82GtMIsD4BxeeiCPnw9IwCT7JYbS7cc3
         te+q8Wvs2fpBBKYB8U4YPHLZtGj/VrtrMAL8DQrbID2vrtqUaQtACwz2U7JzOpRrwz2H
         WaM6XAAD1dryHqg+L3qqJ95McgQSfFvcI1/M+JFCAso+PguIJXFB6xC83xR7n0x72ROO
         xyeQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796962426; x=1797567226; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ivFaw7p53Qt0cKenMy4Gx6JJNL2X9fGVAunZMZW3G7Y=;
        b=JC+L20zINj0/8MKZcnpkeEqNJiQ9eh3zS40nJYpk7YWV9X0o6QMmyuF2hk5nV9OXpm
         nck5SqNUoEVKu83HiwNW9BSiwjHA4qrQgNXyJhzpAMEYc+pojh5kDcA2lugwyB9pOfQQ
         a8kJq45QzvBBFoX6YDar6oVMVlbJM6jmDuy3VBXVzsxOuOOz4JTGJE1pKd7ri6JqQIMW
         GfCUNPrpZNihUIjWwhdgWFmybtY1fErycUQpnpggVdzmkvwbjVIiAzbH7ei0qWDffNZS
         DmqVyYzQ5+lkFVh/OJnAd3ZjjP5ymVhvf7IlpaJyDO0SLEnPTv2IqzLurCMsci/ugKxS
         x/aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796962426; x=1797567226;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ivFaw7p53Qt0cKenMy4Gx6JJNL2X9fGVAunZMZW3G7Y=;
        b=03+mD7XvaK8WNoTQP5pxyMSLuX5FkSDAFV64WV1RdVsgd1yRRksHJNqv7OXcBsU//o
         FJMDdgkJyDt38S+6Ezy6MfRFRF3DIDBfCOmPqyE1SBZEDhWSKv+v9Hk9PPw+4gpQViNL
         dgS8De1DcsOx8/7gXQ/DCH0XRvfXm/Olxb2V8lvQpsci7Ksze7hBWKf1Ux0k/6sHIYRP
         mdpGVRIc2NL7x4CvCHz5anKALwg+erEGQ4pxhO1D5lBoPylLvECQfBG6NbPNqT5hfk9r
         29jLmATQbeIMlErbIA3lfqEe5385lABN8uXQ/fd/TBjhfDebmqmdxhTQV+KKLf2oKzm3
         1lHA==
X-Forwarded-Encrypted: i=1; AL+hErHHTtzQJk8Xn+VR1jp65I8adZjn0JQl6a28SasETnQhvPTbucYNPkT7STkNJlYabDECQJipKjE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EBntIldbHyi1G2djTaL1idY2WsmwrNx+lPXJ52Z/NeqOlMUCn
	6pzoyRIMx6BH/hahEqWaFV+oVIZcf8TTzojrk4QoWJhwBT1+iHMwLtCY37IPQ81CAS6xJ8dbtQr
	n13ebGN+gv/ZWNSm+dIxK6ZRMzMbeTH4=
X-Gm-Gg: AZFdTZfUFQHO1RUkUev4wnn2aZtOQTRQY3xEkyjyXUGoI2W2gb1ZiE10Tzrk8AG0hF0
	sRxC3nBbox6aToIULQy1erReAKJhbRTwtvVFUblZOMtvLC5AcZe0/HR48XEmKMLXIvnXhYREhuB
	icUnIWZBRpB6kX9CAKa98caBAakE7cu6s1ggkt2rhs0JWd2W0REbDOWkY1zwUY8rBrtG2Z2P0cs
	p51ZItFOy7x+9/0Hdyhv3rPgGstEUzz7okmuSvU0WdNtO51n7YCqFb9czkjL8xFHEAbwlaiZF2T
	CLtBFpLuPmY95IADzfsK1jJdCO4ilfNJmkg1ZT3q2dWDdVzf33hE6U9WPcvdrUAquVJqjE6zfiE
	Zb1NI7egbTKds/79WoyLM4jdmkSqOusSeaerzdR2+hbzoDv4EDDH+bFaqfK5QiKsr+7c1
X-Received: by 2002:ac8:5f06:0:b0:55d:5168:bdfb with SMTP id
 d75a77b69052e-55e991c114dmr32180121cf.15.1796962425939; Thu, 10 Dec 2026
 20:13:45 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179682504540.1751088.2207882516178221625@gmail.com> <179682525332.3307.7838914655527127855@kernel.org>
In-Reply-To: <179682525332.3307.7838914655527127855@kernel.org>
From: Alex Guo <alexguo1023@gmail.com>
Date: Fri, 11 Dec 2026 12:13:34 +0800
X-Gm-Features: Aa3M54rSoIP3omp3ROGdCTE_A1FoLWlXu25_1APimHSja49WYjNvucPAYuTXrOw
Message-ID: <CAAi4Z-f41xyQe55mk10r=r11_RJp1uPeaJTUFMAroDUG3ehh2g@mail.gmail.com>
Subject: Re: [PATCH iwl-net] i40e: report media type BASET for
 1000BASE_T_OPTICAL PHYs
To: "anthony.l.nguyen@intel.com" <anthony.l.nguyen@intel.com>, 
	"przemyslaw.kitszel@intel.com" <przemyslaw.kitszel@intel.com>, 
	"andrew+netdev@lunn.ch" <andrew+netdev@lunn.ch>, "davem@davemloft.net" <davem@davemloft.net>, 
	"edumazet@kernel.org" <edumazet@kernel.org>, "kuba@kernel.org" <kuba@kernel.org>, 
	"pabeni@redhat.com" <pabeni@redhat.com>
Cc: "jbrandeb@kernel.org" <jbrandeb@kernel.org>, 
	"intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>, 
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi,

Some missing information for reviewers:

- How it was found: by our LLM-based static analysis tool that starts
from existing bug fixes and looks for other code with a similar bug
pattern. The report was then confirmed by manually checking the code:
i40e_get_settings_link_up() handles I40E_PHY_TYPE_1000BASE_T_OPTICAL as
1000baseT, but i40e_get_media_type() has no case for it and returns
I40E_MEDIA_TYPE_UNKNOWN, so the port is reported as PORT_OTHER.

- Whether it was triggered: no, it has not been reproduced at runtime.
The report is based on code inspection only. Hitting it needs firmware
that reports the 1000BASE_T_OPTICAL PHY type.

- Testing: compile-tested only. It was not tested on real hardware.

Thanks,
Alex

On Wed, Dec 09, 2026 10:07 PM, netdev-bot+sinfo@kernel.org wrote:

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
