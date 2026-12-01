Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112905;
	b=ioN7GmfVzbDZduftsh3ecrVVgluoX8n2nphQ7wKxoHGcCoocKOA7ClSs8o7XFfQRZJMH
	 AzJQ6xzP1B7LLfoH7yn0QuVUyle2QEVcHCPRc0O+ElZczvlyKIrhv2TwlV71psj76zp0a
	 VhJ1/IMQzjR5wBAc18UNna9RlFQcvC7Qoizpo2rdWC8W3d7L+9I7Wk04sh0BV5U5ilbb8
	 kQe3WwJYoMCQTb0uLVDQKl0MPUkUwpD4cFBH8LySfYgGOy0l9v9+AxB03uZjeMTk/IcpW
	 8rFBbjI9z7x/WScU1gI/LlBBfmEXieyd5JcpovwwMXL6jDpyMU7DWBRhF2WV51wBbhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112905;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=uwg4v6OqWuYP49kRqK+Nwj9hqA3VO6Yjfj0+k4mfgWc=;
	b=DTDv9OWrUA9dvbu5apRReEYNG8cF0Kt/gPl2dt5co+G8GE2vOO8CeFmD0XaHBTcp1t7i
	 7x5rlJjSJ5vZZRuXQZcJVQvqGTYnTknGDCFCyTeoIUkYxJ/RICVNsGUBS9ccP9qC9L8Y+
	 Uj04SSPkKLNZuCjR+E8lEfEJQ1Xq0T7tz/dj1yxEz+I3m981TPwcU1ZB5Lu/XCJb5ihGj
	 /iReoq1MS/EOSOYCSyj+y6LfQ2RU8NyqrTz7+a/E6IQyhmWWeMi4CaeidLYbluJZL/JQ+
	 gSHgHoCLrSbGtnoNCA8kET9TfOgsgEjluyqCxLC6qmx+2/zxH9XjzoI40VUH7EaIYTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=buFbQq2t;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15F5606A329
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 08:15:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E15F5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=buFbQq2t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796112905; x=1827648905;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=uwg4v6OqWuYP49kRqK+Nwj9hqA3VO6Yjfj0+k4mfgWc=;
  b=buFbQq2t7JbC0ebHI7Mib4JKPJB/B6V5Z0aJEGs4ltVcd1xXBqMSvFIJ
   5PsC9K+quEt9Zm94eb6wtkyD6S1v0wrRd2bxHVx/D73K/zMKE/5Mw078l
   HaOQV2h+Jif3LmCLQWzU0K6evcForh/FFBkML7wQayRMBPIOO4l9ZwLev
   gJg+7sTw64gI2dhd/Gqym8FN+hFsUJKMHTw1n3FFJ866GdlbdxMpry+zA
   CDXAYp+Dl664KDWPQIYRO31OlhHztrXYQ5Oet5x/9Wka0nKJ2QML0pxAu
   lIAoF6LqHq1inrVg7qdaKtDiokpTfzBOXiIBgyy8+WzdilbH0jnSPcqOc
   w==;
X-CSE-ConnectionGUID: V1OuXQwcQaKgotBfuLxqVQ==
X-CSE-MsgGUID: kh3I1d0GS9OsWckE8awKzw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4940590"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4940590"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 00:15:04 -0800
X-CSE-ConnectionGUID: ODY+y48rQCmzmJiYrbxbYQ==
X-CSE-MsgGUID: xo0nwvZuTYeQskhT4TcV2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="12963611"
Received: from unknown (HELO [172.28.182.132]) ([172.28.182.132])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 00:15:03 -0800
Message-ID: <0cef01bc-dcc2-413f-9bce-d55365160b64@intel.com>
Date: Tue, 1 Dec 2026 09:15:00 +0100
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH iwl-net] ice: fix slow signal rise on SDPs
To: netdev-bot+sinfo@kernel.org
Cc: intel-wired-lan@lists.osuosl.org, maciek@machnikowski.net,
 netdev@vger.kernel.org, Przemek Kitszel <przemyslaw.kitszel@intel.com>
References: <20261201080620.149128-1-maciej.machnikowski@intel.com>
 <179611253794.3305.2209520576387952618@kernel.org>
Content-Language: en-US
From: Maciek Machnikowski <maciej.machnikowski@intel.com>
In-Reply-To: <179611253794.3305.2209520576387952618@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/2026 9:08 AM, netdev-bot+sinfo@kernel.org wrote:
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>   - What hardware the change was tested on. For driver fixes please
>     mention the device (and if relevant firmware version) used for
>     testing, or say that the change was not tested on real hardware.
> 
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> -- The evaluation is done by an LLM so it may be wrong, if you think 
> that is the case please reply and explain.

This change was tested on E835-CCQDA1 and E830-XXVDA2. It is firmware 
agnostic.
