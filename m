Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659614;
	b=W9lUUuTADmGjDtOTOG1CPs36LBMP0GErIyY6mfDvNkCIBuuaKpU3b8L3zMOfLEkikH7q
	 coJ1z5ywagTIsp7/VETPndOaCGT4IL6nzvO1HlaE5zYc2LiD81T5C/iBnsIXgmb4s7Ioj
	 CnVWUi79ffYVsOhdmr639Pqe7zm9fVb68nd6GOQBaTZnyMrI6mxfuFR3IO+7fqPj5nfkx
	 ENmnkrqYHFpNf7HEt7IKW5F6B17Vnc00Gl0VvURjnk8Hu0VPF7/BGaMEqoxlStrWZEC5J
	 d/gqRrce5+jSLvBTYrM/gGVgY3W2xo3sEyEywW041AFRhUQe7deJAuR32hWfIsCehNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=XonP5oAPC9jZUDgJyyHWQXNC9JifAYSl8FGdvjnPhOI=;
	b=msDl6EJNTHDmPJ/fCVe2pZIHkisDE36BU88ZhKbzed2+I+4nsPbbhMJytpyT7gZYuJe9
	 fLkb7aMm1RS+Oa2hXTEdEAJ+9QvbTVNwyyYNorVL+NLqWEGBmoIy7bF8nstWTqoRvRC13
	 1Ijs7EMKQC9XyfTUtADsJEovDPcC7gxv1k/+HDgopUbjjpzzG0dOPIYgMmAUdCTdq+ozy
	 PTDxQXNXSaKMmg9J8pDQd4kCiBn5CtiZA6dV/mwkZLUCSYC3GlrKd30zwnRoQtloi0AZd
	 IFOUDJ4PdDwOUK0KXxf79AD4cS+JfDAp8ICa6MqeJD2ouflvOjz77Dq60hVLviXJYfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lHashT/t";
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D05AE606A31D
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 16:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D05AE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lHashT/t
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e0aee413c2so662788b3a.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 08:06:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796659613; x=1797264413; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XonP5oAPC9jZUDgJyyHWQXNC9JifAYSl8FGdvjnPhOI=;
        b=lHashT/tZVI7/bt0OKuiktM6xVYn7f2nYVQdewzyNjfc8YZ9wUXe4eVX0tDrZ5kvFr
         wxI4AMa8rkZPVBP15zFtGLc8UsdXs2XXii4iQdfiUlcvWOUZj1/gwYbsn7s9UrdMlucM
         L08nLasNziIqZ2ILa+Os6Nd2GHLsXAliZKshr6vQftUu2ZEu5PQ1TaByLg/gh+s3kr8w
         O1DfG165NfPfHSv+CGFFpbQKTd9UB2oy9cy53VUGEC0sOjHx4goZJBgUa0fCLJaaO0Sc
         XxWqZBf+YG1vmNHchqrb50vwo6WQ7T1ImU6oibBYmKCfILthHV6ssX4XkspoAwu2/yTY
         kG2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659613; x=1797264413;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XonP5oAPC9jZUDgJyyHWQXNC9JifAYSl8FGdvjnPhOI=;
        b=24ErT6EUjEy8Bi8QvBreQwdGvv+EYc+4ez+yeiyWh39oGxkZeTCzNR2pritvXZRFRV
         ctnDltjyp9pU33o4N/rXPl2++psQU7V2McPdZI3clF1R4Rh4QFqIAs1KFoqfgJ2Dgk2S
         hoiwKhU9KZkTbhpqfzb7ngl3KMJtDfcZM20ajsPqXhF74a+kTGoRhKBmJzD8w8vgeF49
         +EcO6iZDB3X53GqyradwfWVPIdVv8h5Tznh+hVYirVtN7UvETdMVX9foUXSKtBqqJC+r
         vPqTC6P96mQ/csIo06R+VsIpkydrdN66OB4lYwNF3xhCv7bvjrFmZ24tVfnQ40y4yJvg
         oKKA==
X-Gm-Message-State: APuU4Z80AibJR7MtlhNL6LJGw+EaWQQYrefBxBTynhLTNkKIVV6doavA
	rXgHv7draYH44SUfKLnb47TJiLyFbIf5LBkI3qXM0xXVXt+Aw63oe2b5PJxERS32
X-Gm-Gg: AZFdTZecfMKpn6fS1qHthoBvxH8nzd/I9AO6/Db6APj3b6gYTePaxmwSnDAJoQkVJDJ
	uG0oZOkhdGyKPx3lXovOQFQbnJgmIiyNXqUd7Ib7+ximOlLp50+VQbDYa75Ojl1haQIo6msOB/6
	V2GO0nE2Tww1kgK7KdgwC5OEmEhNlvuqAxo7MH+zPmdfjZ9iu1Vdi9OV3GGkgTy3Xf0W0ROayHB
	Dc8o96PF9BooMnLSynY2hGsgE/SoT79aPeSbHriSGrn5y5EaBum8SPZRsRPGt4k0ZDDmTNAAoge
	ZlXCmtR446wGa9cHMiatL/EtpY/m8On6zHca2emdd3oDLaSB19HwtE0V9qaUxeYBgWI4kLHOchY
	jjL7l4y/2wVTSA8KD1fV98h2+aJ7kJioxi+6xp/TJz9USuH5qwnohI9yMl7ID/fO2iI3vR0vr/n
	+V4nKShASoshz24qssOLW5zYhnyABPjNTAtiWOWhIdsXTEq858UDE7pCs2dDifyF1uxdco8U147
	E2yakqkO93sEOTTuawtySWHmjZameCN5S3qODYehoswR2sHj6pfPTjjPCOU5Bw0XqTGt5Q5wO97
	2pFUPn9vaE/2+yuEN07Vk7Iz41vjbn+ZIIZCm+GV
X-Received: by 2002:a05:6a00:3d42:b0:8e0:d02a:bba6 with SMTP id d2e1a72fcca58-8e0d02abf8amr4706794b3a.41.1796659612667;
        Mon, 07 Dec 2026 08:06:52 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e0daf71c7asm2750176b3a.47.2026.12.07.08.06.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:06:52 -0800 (PST)
From: Alex Guo <alexguo1023@gmail.com>
To: netdev@vger.kernel.org
Cc: intel-wired-lan@lists.osuosl.org, alice.michael@intel.com,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH iwl-net] ice: map 200G PHY types to a media type
Date: Mon, 07 Dec 2026 16:06:47 +0000
Message-ID: <179665960713.1196348.3940485650575641005@gmail.com>
In-Reply-To: <179665804477.1184304.5098156870738807181@gmail.com>
References: <179665804477.1184304.5098156870738807181@gmail.com>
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
  ice_get_media_type() has no case for the ICE_PHY_TYPE_HIGH_200G_*
  types, so they fall through to ICE_MEDIA_UNKNOWN.

- Whether it was triggered: no, it has not been reproduced at runtime.
  The report is based on code inspection only. The media type chosen
  for each 200G PHY type follows the matching 100G type, so please
  check that it is right for E830.

- Testing: compile-tested only (x86_64 allmodconfig). It was not tested
  on E830 hardware.

Also adding Alice Michael, the author of the commit in the Fixes tag.

Thanks,
Alex
