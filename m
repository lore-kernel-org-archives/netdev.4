Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797040339;
	b=SSKd/FDEeQ410exp8p20YepTBCHcJez+acpfcsMK7HALdYgUa3Z1xtwqNsEfy8SR3xzS
	 ELHE8eTvFp3KczgqWzlruVlpzT4z9tgfKyahXrABBgTSTIjP1PhDEo+S3LWJ25QUyMyrN
	 wBAmWzPqqm5zQb5QgtKkT8HalWdDajpj/0O4XmP46L22rUywSWCCq1F5n4h5oA0FtNihY
	 1NV4u2zn9+vwrkXgyZgukXVj5wZqYt6hi7KryzgLFF5FvRYnUs6rzftpn0Kne2/lOpJZK
	 cXtidU+MEqm2HgyG9kNEPY8csQgCOnwJY5ecmN1PYxRHtX0pL/VQEXZrcw6PVjhux+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797040339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Osjgvmu7yhb/+vFJLAj61y/3O83f9zS5QzfYsJFhzaY=;
	b=znFCKdHhHsI+0vd2ZCsjLuDm6YHW+HamvomdtMK4/XZZeiKaXeU+yaPV+BO5FuUyms1a
	 ENYhPt31H9H5bTBnOudEbWVlG1alJNSaG1m6jLeapXudMxFjUHnOeT7BNdVkQ4P25zGTO
	 b7FWJTPCXj9FgGsTv5TrEN7K/A7gzjST7JQgmQQDSTVQdh+A/Gu322XkJw4qrr6BKUfzs
	 U/pOBdjnALjijW/KBBiBiInl4ni16Yva401UC4l/V5z8PBXs/t+8YUfc67LVNAUkj9B6K
	 9yHmdy84Q3gGR/Q+WkHok49rozAdN+l4+GqchK1Z2y7BGLxDSn3yIF8ShLU/liAAzqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ox/Shq9o";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4744606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 01:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4744606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ox/Shq9o
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-387609bc451so1147348eec.1
        for <netdev@vger.kernel.org>; Fri, 11 Dec 2026 17:52:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797040338; x=1797645138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Osjgvmu7yhb/+vFJLAj61y/3O83f9zS5QzfYsJFhzaY=;
        b=ox/Shq9oS9dOxxJtfq4CgHq9FuoKXTqnzsItP39dOX/C3gI2obef0A8I8jzA8oqyXg
         7ntzK0eS8TgRkJOkShPxENH4vHoGKpVqmtjl+/aGAdSOfmsjgedvdAsV+YWX+oYNN/hk
         V3n/xUUHKyDpIdkCFlzCI7OofdMudFXVaX8ABpJ4Lgv7RmT7dJAOKI2v+AK8PpWigVS1
         U1LByuCkF2vedq74/LHa+IQXaJHw3vsS7Slajw9hvXxXj3K2Ther1HDGDkUW7MtS7ZDM
         6J+3XOYeHvF/6NmbpdwB+gllFx0zyKWxMSx3JR31uIwv8GecluvMsP6+OFqzM+T3wvL7
         hTeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797040338; x=1797645138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Osjgvmu7yhb/+vFJLAj61y/3O83f9zS5QzfYsJFhzaY=;
        b=vSH73IONSH2Fy6hcnyLDFUCRgwkfL+QxIVfrqH9eobC/QBPo0cxlog2hkHWK8DUi9g
         1VSWJgr6DDhvD7PxIr9/AWbszxR8QiTVI7x7ZpqjUP/7qyeIMOF/AtOd1LNo/8FUSx8D
         mvksXqZzLrk55a7pHdQdC4n/HyEypKg66NPOmO5+WR69/jArE2nIuMoSy+PzKLIA+YRZ
         TGKkRtc54sRz/g+LD193DAdUy3CWIzMQa6JUKxoPNkjGW7/m0BFeGlBveveaXF6zdWUD
         ssy7aTnvpQChqCGVGFmvA2ql5WBcqoNzcleFBhMcKpOywn0iFnT5TH5ACbAvx+w0xO3W
         Mb4w==
X-Gm-Message-State: AB4q+uEVZ9ER0z0RilgPHaw2YMOYWGl/gnxqFNwy/FDUqH/I8V61h1Y7
	pW5B96JPTjjcNOoHWGvahFiKe1QjI2xQy7AptaBOt1sigFSEJXN6Ql2i
X-Gm-Gg: AZFdTZecbFsVISGMgKtz4SthjiAwTYcCWxSb+PDZ4VJrPn69uRLoh0iDSQQgOA3z3Ee
	ZD4LyEirV5hPyWZPuiBCu5TW1o6GROeBr086v211jAyOt6yLKDve3WrJ6L7jKTF0FiPuw5F7PH6
	kH+VLRrdGTxIHzH80T1muQVMoehAemQDIcjAtRBlZUjdXvLEU0PKtt3SKcURYrHRVREOaRi6zM0
	L7SELchFzjDzZLiSBWTFAKUY1So/Gap0MOIsef4YzV1nxVXjgUrsfC1CXSRgmbSFjLosu15dGXk
	j6TmH+g38TT6WmOzI3+0iwUGktnJVKamRMUeCk7C4LdzzTFRhzeXoNXIssh+Y/sw1VlXWW6uA9K
	y115aWJpwSK2dcrFEwYXhIfjZzcQcuURF3WHjTTPwzXIo65Em2S/X8xm5nNiYYu70H0UsDewRzg
	D2+ud81Yp0zUH/xw4dYWQnPyA21KARTJjsXkgnjHy4UUyM92YBGwXBCPo8ty+w8r8H4HMz1Kqay
	D/I8kcq8tW1y5LSckPPdGmAA9+lmaGPSLsOcUj+jaZls9Q+ilgU/1XQre9uwC2aSXBlP4/rDfiA
	sURwtMmi+DpnwL/2+7hkwpEcQOnXfo8gFOsHQBwN2BOz+xIsnCuoRpBYq6esE4cYBA63lujlozT
	3CHU96a3Y4h5RIlw45umGF6KNDf/+T+AVDtQc+BU1xQ==
X-Received: by 2002:a05:7300:a90:b0:386:d9ab:5cf4 with SMTP id 5a478bee46e88-389f46cbe14mr605969eec.3.1797040337800;
        Fri, 11 Dec 2026 17:52:17 -0800 (PST)
Received: from l ([2603:8002:ea00:6800:6f4:60:c08e:f29e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm1593291eec.4.2026.12.11.17.52.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:52:17 -0800 (PST)
From: Dave Seddon <dave.seddon.ca@gmail.com>
To: David Ahern <dsahern@kernel.org>
Cc: netdev@vger.kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: Re: [PATCH iproute2 0/5] reject rates, sizes and times that overflow or are NaN
Date: Fri, 11 Dec 2026 17:52:16 -0800
Message-ID: <20261212015216.1492915-1-dave.seddon.ca@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <d2d2abfa-1c42-4261-9604-f75f378ed909@kernel.org>
References: <20261203064014.2272012-1-dave.seddon.ca@gmail.com> <d2d2abfa-1c42-4261-9604-f75f378ed909@kernel.org>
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

On 12/11/26, David Ahern wrote:
> these no longer apply to iproute2-next. please rebase. thanks

G'day David,

No rebase is needed. Andrii Tereshchenko's series that you merged
(b52a59c6, f337ebd5, c22bc359) covers the same cases. I ran my 35 test
commands on iproute2-next at 4ee530ba and they all give the expected
result, so please drop this series, v1 and v2.

Thanks,
Dave
