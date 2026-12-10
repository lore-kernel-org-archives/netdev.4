Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942226;
	b=IQwxZ4us1LZ2qzsv6qcc1giR3wMQzs2a6YCNw4SWmCZQtlO7YfSfaDoc5hIgikPF5npm
	 /NJw+bVj+K0MFX32g542bK+72KDVdtwnm8QS9GFuQNF5zRKw8hRXbWAcCequrMMTuNCbs
	 5xeIpNpSEn8uUQXmDA0oOunX/YYUpB4opz/7HRNEUEvUQ2DCMoJrWBmxNcg92NRjo0QbV
	 BQ4lOjVZ6GZlmVfA6mA74oxqYD3Ggx7MST11gOLQkr9LCalX8eZ/YBHHZqjbDFCLNAEsS
	 KQkXqYUC7Xr0tCeemDLp8nn6smmzbg77Wx/kyjl5knRxVTQPnsXs00m63IpvPv0SOkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942226;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Bh0ifKMvGV0TvDaTwdDpB/jZ+n2b0WL0OUwllXMwszc=;
	b=zNT2+wYUmC+0AIQfexyykp+U9tQ1SW8ZtyK2m8eRx/Yu/moQtLVMM+OnK8Jvw7jXbJRI
	 Iuxp3F7CwICgSpbskMLdnDFmVLCFkLTmQ0tGta0lya7ZLs5DhLvvv4HUDOVWiDOqBniGV
	 gpUVi6y0a6wYNutxZ1cYFeYRH/RtISIEPWw3D5kvUub568WJjPHHDFQAS5BOnJsBn7ED9
	 6CQqyj9QsHw1QaasB8mQclUq9F/Q28vC60SFn13CjONmxY9pFmuPwW8N69om7yDEX7gOj
	 xqKN6nQYna+pHDsBak4z9pM0o6tsUzU00t78IIpzFlwnjbehY4trFjM2Bi0x5Pe/3pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mdfb1+fN;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9470D606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 22:37:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9470D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mdfb1+fN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796942225; x=1828478225;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Bh0ifKMvGV0TvDaTwdDpB/jZ+n2b0WL0OUwllXMwszc=;
  b=mdfb1+fNVTLzuVkxYmkBzkzTSqtlMCrFfcZmAplsWJY1iFOBW+NaGrhx
   qYnH+nxWtennjZJsCA3mtJj/0WKLaoKINQtvmfhJ8d7C+JcEnrOIci3Gs
   syJMiBVQdYX7Etn4Kre52bW2qiNy+epwxzN9atFtdZrZyAbr0y/3+WU7N
   ngvIzmYns+rRMN5C6dk37i27HUYfNm31GieqreIY8gFcG0KDVTnljelah
   O1logLm2GX65V4Dx177MqVrRANIdPjaZ1shj5Qc80hlthw9DjmEMLQ9QA
   ryuV1pz11SN22Ri01T8QmE/ITavbobFRaJvNrthv2gsNvt1GjSwhd11xQ
   Q==;
X-CSE-ConnectionGUID: CmPCNSfRT22kIkgJWmj5PA==
X-CSE-MsgGUID: NuW13aU5TCSnrfHutdRWPA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5945638"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5945638"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 14:37:04 -0800
X-CSE-ConnectionGUID: 70wPMpIrTKKMAYq1LdagoQ==
X-CSE-MsgGUID: P88idM6DRKesWBZbViNlcg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15817224"
Received: from anguy11-upstream.jf.intel.com ([10.166.9.133])
  by fmviesa007.fm.intel.com with ESMTP; 10 Dec 2026 14:37:03 -0800
From: Tony Nguyen <anthony.l.nguyen@intel.com>
To: davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	andrew+netdev@lunn.ch,
	willemb@google.com,
	netdev@vger.kernel.org
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	przemyslaw.kitszel@intel.com,
	jacob.e.keller@intel.com,
	emil.s.tantilov@intel.com,
	dima.ruinskiy@intel.com,
	aleksander.lobakin@intel.com,
	maciej.fijalkowski@intel.com,
	poros@redhat.com,
	adrian.pielech@intel.com
Subject: [PATCH net 0/6] MAINTAINERS updates for Intel ethernet drivers
Date: Thu, 10 Dec 2026 14:36:45 -0800
Message-ID: <20261210223652.891049-1-anthony.l.nguyen@intel.com>
X-Mailer: git-send-email 2.47.1
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A collection of miscellaneous updates to the MAINTAINERS file for
Intel ethernet drivers. Add Jake as a maintainer, add additional
reviewers, and split out entries as needed. Update the status of
drivers participating in netdev CI and update the Patchwork link.

A big thank you to Adrian Pielech for setting the netdev CI up for the
ice and i40e drivers and to Google for providing CI coverage for idpf.
---
Given where we are in the kernel cycle, I'm not sure whether you'd
prefer to take this through net-next. At the moment the series also
applies cleanly to net-next if you'd rather take it there.

The following are changes since commit 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40:
  Merge tag 'wireless-2026-12-03' of https://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless
and are available in the git repository at:
  git://git.kernel.org/pub/scm/linux/kernel/git/tnguy/net-queue 100GbE

Tony Nguyen (6):
  MAINTAINERS: add Jacob Keller as maintainer
  MAINTAINERS: add additional reviewers for Intel ethernet drivers
  MAINTAINERS: update Patchwork link
  MAINTAINERS: add entries for supported drivers
  MAINTAINERS: add entry for ethernet client drivers
  MAINTAINERS: add legacy drivers entry

 MAINTAINERS | 50 +++++++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 49 insertions(+), 1 deletion(-)

-- 
2.47.1

