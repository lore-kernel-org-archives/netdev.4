Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911321;
	b=qBwILVepb84WIBLr2hLUtTtn7POIzAPLuBGEfJdn9UpfAIjlTRb3CnId2QPs+lxAhiRx
	 0O01MdQpdXl1+S9CXjQcPARkxhNA1HDd1fLvUgaV/p1xg4AxPZF9CSY1nIhkZxnDwBpJC
	 mOhCp2PVWBqA4XVRGnYpTjtjlLTWAl82AmpQZYmrXFAYyVZMunPRz1G4clK2P2imWOmfw
	 5+6b2ojmTU+Uem72Sq1TknGmO4Hn4yR/zEMlSqGecIL5grSsQy5KNAs1t+RpbYkDAqCPg
	 ZyD3qsr4s9ArsshI5DG6DkgvrQ+uCyk605k/9aQwA+QWuOhOhUTf0KXU/nezR3P2/VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911321;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=KSR7Vl9vg0hM1g8vweD5Q3ZmBxK+aWFwCgnodN5VD2E=;
	b=SyD4lso7d9/dxgSWTYAWDSqnhMzIlofGKhpdW70uSr/HYrIJ2oAjALDnH1JxPkIS+FM2
	 IjzmCgboxLudQdngSFvpdDEUSbCQSEPFySiPlhc9iOMSM4Hp02U//sRZkN9ZnbR4c3DWu
	 DG4uk9/qOgWQyX+VAVZuBHwgOg/BcJLKpmNxbIZfTGy0iF8/PCnZoRcfuKMBcOxOP63ny
	 e65Bp3dQZS15hViUkX8MzQ1ntmJe248a+3j86Aov5HydFHJGrKjSJcRhvFpt8pgEHcQID
	 GvtEmTfsfIElYDUN937MSfsrOe4geUyGAX6wfJw/zDnEC6OshgcD2I8OptTD3QE3FzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XdNySDME;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB87A606A329
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 14:02:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB87A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XdNySDME
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796911321; x=1828447321;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=KSR7Vl9vg0hM1g8vweD5Q3ZmBxK+aWFwCgnodN5VD2E=;
  b=XdNySDME8NHCfP7xDH+COI6FbhlN9NLriHHSa/M6WVfpcr1SbNu74TbI
   5jfT3FAkKeqrXYB+vHgQDadYo1psHc4+sgfVtIQChIWFyxuqFO1vGkQmV
   3OjajcOsjjZlCTGpdhkeRud0DAu3AviA5mGJ5Bq3v78XKnNzI55tyVEJy
   G5S5S0L7Y3eB7lAgIPWw6mj1qqSSwEeYbTQfTet35cSOp/EYRZAVhrQlY
   LkewOV7mvC6n6QEZCMo8yc2Xp694CgmpmDOVt4fnfR0UMjpIsbEhYvIev
   1Rl41+MskoivWX7MD6msD+mX59QjWscSuLyTnQi7vuIO+CXgZHMFOjaMm
   A==;
X-CSE-ConnectionGUID: Qfz8Va7PTEuU2K1vr6jhBg==
X-CSE-MsgGUID: RMYzj8T5SSWYiRIEAk1x2w==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5923933"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5923933"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:02:00 -0800
X-CSE-ConnectionGUID: gRzZnISJTfK3/mxCX8pSAg==
X-CSE-MsgGUID: ypmICg8FQouRSeEKtruMcg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17545335"
Received: from mszapar-mobl1.ger.corp.intel.com (HELO [10.246.17.83]) ([10.246.17.83])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 06:01:58 -0800
Message-ID: <be122714-75ca-4adf-8f17-f918b54200fe@linux.intel.com>
Date: Thu, 10 Dec 2026 15:01:27 +0100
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
Subject: Re: [PATCH iwl-net 0/2] ice, i40e: fix info leaks of uninitialized
 stack memory to VFs
To: netdev-bot+sinfo@kernel.org
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org
References: <20261210111410.213138-1-martyna.szapar-mudlaw@linux.intel.com>
 <179690142934.3307.13704501275293132204@kernel.org>
Content-Language: en-US
From: "Szapar-Mudlaw, Martyna" <martyna.szapar-mudlaw@linux.intel.com>
In-Reply-To: <179690142934.3307.13704501275293132204@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

HI,

It was found during an internal code review and confirmed by code
inspection: struct virtchnl_pf_event is allocated on the stack, only
some of its fields are written, and then the whole sizeof(pfe)
structure is sent to the VF over the mailbox.
It was not hit in production and there are no kernel messages or
crashes associated with it. The only effect is that stale PF stack
bytes are copied into the message received by the VF: the 8-byte
event_data union on reset events (ice and i40e) and the 3 trailing pad
bytes of link_event/link_event_adv on i40e link events.

Thanks,
Martyna

On 12/10/2026 12:17 PM, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>   - How the issue was discovered, e.g. hit in production, hit during
>     development, syzbot report, manual code inspection, LLM or static
>     analysis tool scan.>
>   - Whether the issue was actually triggered, or is only theoretical
>     (e.g. found by LLM and not proven at runtime). If it was triggered
>     please include the symptoms, like the stack trace or kernel messages.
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

