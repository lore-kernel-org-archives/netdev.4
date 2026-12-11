Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796964067;
	b=25ZHdN0xDwhKubI/OCzspsJieaACAj/jxSeNcBtMRNaiC+roUwPNBpJQDLE8akmoYNRw
	 4vp03U4bvdmiJfUbPGgD+l4qaTk7LdR7MvQW1TrBqquPItqaP5NZUFdaGdggS6aQjzs5y
	 rOnmyHMBxRe+XOwbotKQhwO1TeCuc3evlTcStX69qxjmEFgZCA1uQfvJt06DhDiQFNc2J
	 NUAUWIXw6+lWiQQnP5sP7k4FpM1T8CPu9VigYOvni78eIM8cWtQF7RgSSoX7wcKK8k16E
	 Qq2nJX0TV5zMugPqme+kHSw61dwH7GAWt8J6j1fMsucbM2T+J5xMxl7QNqiYak9yGiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pFewNHNCh3I9j6f2U+W5jk2FXzXymxxun21ZnNxBg1w=;
	b=WDUmJo1xKs07O1H5R7zJ1hL9A08auLrSpbFr+DlxP4+hGTf6XIU8OTFVA1grancLXmD7
	 PiEtmLhmo9exfud37pUL3ojjpT6/ofhSELqTlzJf2L50tKxcgvHgYpO6SkQLsyfX5Lzb8
	 pfPF59lhKWOgTd7kz+9USHgYlTfsi6Yq4ReuOURDTS+vO5diMD0KPEcH+sHdoiBD8Ntrz
	 Ux3QlN8wvubJ88LdNyjmFumy+70Ov+sgf0MYnKocNt7FJCCrO18xYWSFshFJtMLlh/wiN
	 wXww9p3jBhD/g9hZA/4oZCZdDQV95LPsL4ZNrXTVsI1PXN2rf0sR+eyGSYTVjVspwVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ln6FVxCN;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78879606A31D
	for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 04:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78879606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ln6FVxCN
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so222996b3a.0
        for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 20:41:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796964067; x=1797568867; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pFewNHNCh3I9j6f2U+W5jk2FXzXymxxun21ZnNxBg1w=;
        b=ln6FVxCN3bxY0Ze+QY47OEwesRQl8GfREMxNQgAbsKi/G+cE4S2jtdkBl3mKWTQySJ
         9xTxLMdUaRTMG1hMZiI7NfRYvkct//p6hFwv7C3uuOY6rJl+mQQHF0YcPbKu+wlg2D74
         2k+S4WCwjwoiISaA6HBvWttDst3Xi/PVLCuJtqvZWsbfvSmTO/izNm+rpW0FFP73rnvc
         U5qTip4ZJGF+yzBi/809B32gVGbbZjQ05dbd+WVzsCktc6Wt7jdlAS81z1l415Bh/ri9
         QGAv5i2BvDIGyrRtOrj3X7Ms0ilbEWE39sA1xvxs7LqgFRr10L8HaQmAmyNrmLlrmB7X
         Zyjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796964067; x=1797568867;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pFewNHNCh3I9j6f2U+W5jk2FXzXymxxun21ZnNxBg1w=;
        b=feS4GvyzggKdCo4YDBugvzzRv8L+WIIqZZCnWvEYqBm04JMMm6+JPvsKSDVAVbFmzN
         XdJK45ZFBJCXCpE7D5RzxX40KvMLlZnC1tQiDipluoF6NjhziYNcVz/FC4xlaZ33ajod
         VHQdaAZFU6hkIscUpGrAO97e6FHwvKjaBhn7QgMwjJrwpFTRBB8tce3S6E0cqns0RImx
         Pf5UamZBPVghNwlmndW0BA4Aqe7VW1PYCRVzUAc0SPn93GjIMavK51GmdMq0HS6u3d75
         EqHc6DwIRfRbIoBqchmRK7WkKKCUB+S/q0oE4oCDOHNxLpA1xPtcYbOh5+f5A9qKBKSC
         UiAw==
X-Gm-Message-State: AB4q+uE+g5XX0LS/ZGoKwYMWr5jmDlRE2GbswmmXu3WIMwH0uA141rR2
	PbXsfekFEd7NM2mDVC2Lj9C6/+dL+e300PYLWLOx5uv57vjpmMlLwp2jJsWzag==
X-Gm-Gg: AZFdTZer91BfxAjR/hCqR111e+Ew9jRIT/8XqRNvxfkcFjxNK74FMQwIkg2bLJVHRRt
	YSjxpcFunrdxBqqt4sPpU6NAgi9J5JBw7UVE9QBsq+dh+RBp0lnoCnfyNea+iWcRilqIg4xSQru
	0owQkTUcpijkUmoaxw2mfHUSF+YZ6hqNw6aY5jtLsc20nTbRJN7CtPmTge8HoFY+fAKmDqwK9dz
	JpGE8sJjQByMU87EBR7ZqI2F31az3DJp72iDCxfel+e0wu9PU0pmgxONqzSlvlbK9NIRB2k9aqp
	ZCWk2kbWcXq3TWMElIpoi0qrAkzPmhCSy5Y1o9EGWA67xODLfO26SbLHWNngTMXN/T1ol9Nho7/
	jtkPcdBmzFi8uSsNvkgnZP7/0civhWBZUwoDgeNLDACHW4w34gKlQhIsE8CGrDMx34/8is6JVY2
	65dRhub8vGLiV9grkLs1kRHsR7qiJNKSfV4FA8f58AuX+Ohpq89z3VofrYCKUUPORMgHTYrEwDF
	gA1yn/2OZ4RxFG02KnLJWw8gh1H5JpRd5H8r4bipAOgcq2RjWkB0+fVF7nd7HUhWndl/o03+OLC
	tg29RTrnvCUQ4hLZQ3Lphzw5md36Y5pHtiJt7ny7
X-Received: by 2002:a17:90b:568f:b0:3b8:23d1:bb48 with SMTP id 98e67ed59e1d1-3b8ba8818d6mr1160184a91.49.1796964066520;
        Thu, 10 Dec 2026 20:41:06 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bedf0949sm1316319a91.2.2026.12.10.20.41.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:41:06 -0800 (PST)
From: Alex Guo <alexguo1023@gmail.com>
To: netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH iwl-net] ice: fix 200G ethtool speed to AQ link speed mapping
Date: Fri, 11 Dec 2026 04:41:01 +0000
Message-ID: <179696406189.2226993.14831402269978738458@gmail.com>
In-Reply-To: <179682498295.1750510.6111917676203606469@gmail.com>
References: <179682498295.1750510.6111917676203606469@gmail.com>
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

Hi,

(Resending to the lists as plain text; my earlier reply was rejected
by the lists for containing HTML. Sorry for the noise.)

Some missing information for reviewers:

- How it was found: by an LLM-based static analysis tool that starts
  from existing bug fixes and looks for other code with a similar bug
  pattern. The report was then confirmed by reading the code:
  ice_adv_lnk_speed_maps[] has a 200000 entry, but ice_speed_to_aq_link()
  has no SPEED_200000 case, so advertising a 200000base* mode with
  "ethtool -s" is translated to ICE_AQ_LINK_SPEED_UNKNOWN and
  ice_set_link_ksettings() then rejects the request.

- Whether it was triggered: no, it has not been reproduced at runtime.
  The report is based on code inspection only.

- Testing: compile-tested only (x86_64 allmodconfig). It was not tested
  on real hardware (no E830 device available).

Thanks,
Alex
