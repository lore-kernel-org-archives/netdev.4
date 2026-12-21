Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883824;
	b=qbSzuxasXLvcU77t+OEZF20x8rKh/GTzfLMyDFTwA5yE1DOuvd+iEkWagzXV/YcEq1vH
	 LQe9Stp65ZOQHEDDHNcWCo4kClKPmT7JfDuuDQn9ySf+PlQJdjBU33LlulWrKLKAn381y
	 xhdrxnb+N3zyJXpK56bLcPuFuAKNL+KACQggbAwqjYvMDxL/V2FpFfmOrpGrIz6zRRhg9
	 RsZ37gNtPRNVsd0W5JMG0Lt+i7DaD5W1BSET/OvTZQG6PdNaCAJMt3GadHhLycdlU4Xvp
	 1FVn0gpkbRu93vxnD4sgIORf/3NDVK0RktWUuuEXebDL33jQO3W/COQy/I7yKc3my7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DMeipBYYxUcG8WN4W+WqYvPW89ofy3byedADVhU/Ceg=;
	b=LadXdahK0iilC9Zj2jzs9Bvq7X5fYRd+ySjqvT5emvbX0BeezNbdNid0Mpd5zxIMpzhQ
	 tMtFCwbZ82o19bZ6BC/bGEKU7amL0o2qQTLQ60nvMBPTPrne8qh28qbIVQ8YXRfOPqY0v
	 jtEmSyFsn/M3VXEkIMqB3DRMczL7Y14N66Cx0ENdaZDe+hxwqIqWv5OGcH1rvNgqwkwdI
	 87KOzi3u/eIdgrt2FgrDKF4Ccp/vee8qW+WL7lj7niwKv9+vl/eirQSJFnAsQWOIh1cnQ
	 aoBbRMrnPBfIJfR3GlkEskiXzOV+qqXNBtDX33zoJ7NYjQG3U0O5mmh2rr24JoQrkkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J1TgxsUN;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C89606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 20:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2C89606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=J1TgxsUN
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f1d18fbb98so922785ad.3
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 12:10:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1797883823; x=1798488623; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DMeipBYYxUcG8WN4W+WqYvPW89ofy3byedADVhU/Ceg=;
        b=J1TgxsUN+0mx7ekh01XYfYtebB4QfC/j+AUxquu+9jH1NK08z1gxsY1Zv6blcw/Zya
         5HzRrd5py1mjVukVpeM2UR6fUwt8jm3lTORDvPji8FSrfYI/RjuY1pGZIhHHTuujr4pc
         raHxDCZLwtDES1/xPgL8c/7AoEX3t8uXYllLxheQseZ5tdh2V8ukswqIkbXFRk2mwKgc
         v2Fci3zo5RmPbuEoYZfZoMMbOY7bbV9KCHUgMAi2526h7HgCO/NZOPxSIWXJN3SbSeui
         OkF7qiy0/SaSxoMCq7Dbh5Y3w1AhGGHIwaZarQ/acV7hWW5LcNaEdWz+pLdErrQ8KTC2
         ZdmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883823; x=1798488623;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DMeipBYYxUcG8WN4W+WqYvPW89ofy3byedADVhU/Ceg=;
        b=XkQU8IYDlGhWeQqR/Pu4M0CuOWK/KOibNc5STCaQGGMY8zVLYFrymG1fvwHzOjd5j3
         oiSu/mOuglPf4F/sWrWbGecKr7lGx9nwzVZ178j6yTH2s0h/MjBSVtPj2Q/vNvzS6nga
         aMtWPXzxwgmqqcr/ssuthW5UwLd3TZ0pat3BKyC6KfSKraf4Qbtvpj7vvi1TKnFwEYYb
         JVwL0Z1bVAnE4tKj4oYQJ9+yR/LJw+Uu8DnOBn4tnKfJErP2NYpCQSlrKCg6UjyV1AJz
         zmZU6uQM31M6m8lqWc2vNGeAL64kaDR5wY7EGFO3fX8mysllW7natCJsG2SSLamagO6K
         /CCQ==
X-Gm-Message-State: AB4q+uELRztHKBJ4dAjdGDYrzan7jHF8EFAjEl3u+YveneL6gEjrqLn0
	E4JQqswDWaYr4B97SP4pQ1awguGOvn+obzIysQH7+AhsXh3y3iWriiPDgHtExODZm3fzrLZVkT2
	jsgaBoTk=
X-Gm-Gg: AZFdTZf6Huyc989z2Z699SMknLPso2x8diKsa5uUIxVKRRdx6Crn+eitVhGQlp8gN+1
	aPGc4q/ePtEz4j5V1pcQTuSbXugEqSyUkCApNT7+j+flY1gqnyNKn7dMHZIHtmzmhGprw0KOsOD
	VPiDo/7sYJdyM2VCi7gVH5W843Z3nc/zYKF/td19x9787UkqqqjH/Z7ZcD9zDj3ZOy4kPFShmpq
	eJuOlufmpidk4A76EmVpAsUDfoxOzBdQHqYqZUcwLTWAFaun+Bp9FmKHMDw1QJoGhcVTDDBVHqR
	WEn90s7GwsV6L0fiHVSR3tir9WP2cshvxDWiBhC4dTpjtdxAIRYVgLB6ZSfFcWw/gjD9rQ8q0Sx
	WDlFJDpKTOJjy4WU0gCNZ/jtc7eSzUaznsHg3VO5/t+4dAho5fDkC0zFcO0+Xc+D6Vi1f45ZQAF
	5CxzpAqusRbZaLKLrL1R8YHHkLp0ROHAi6qAsFb5oBtzRdbqh9YNrgT7CGeU9iv16mqN0DJgpv+
	Iv9Z7wXZBZcnVl9SEpZ/o1FW7tPdsW0KmUQn1bobXoKSCNTquZUPH9YBmdfMYvIv5aywjfJzGo7
	sBSnGkoq0n7y4kwmhrxXMzSuTpWgBlASiyURVHHu/0soKe1V7JwrExJQ5xH+VwswUKX39GefM5G
	hc7HsqS4ORLjMDA==
X-Received: by 2002:a17:902:e948:b0:2f7:337e:cfa6 with SMTP id d9443c01a7336-2f7337ed263mr31355685ad.26.1797883823112;
        Mon, 21 Dec 2026 12:10:23 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75509fb9bsm18834235ad.34.2026.12.21.12.10.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:10:22 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH iproute2 0/7] man page and options cleanup
Date: Mon, 21 Dec 2026 12:09:13 -0800
Message-ID: <20261221201021.409664-1-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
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

Small series of patches to fix man pages.
Found by doing make check on man pages followed by AI scans.

Stephen Hemminger (7):
  man: tc-flower.8: drop stray .TP before NOTES
  man: tipc-socket.8: drop stray .TP before .SS headings
  man: tc.8: correct the OPTIONS synopsis
  tc: correct the options listed in usage
  man: tc.8: document -Version and -help
  ip: correct the options listed in usage
  man: ip.8: sync the synopsis with the parser

 ip/ip.c                | 12 ++++++------
 man/man8/ip.8          | 31 +++++++++++++++++++++++++------
 man/man8/tc-flower.8   |  1 -
 man/man8/tc.8          | 38 ++++++++++++++++++++++++++++++++------
 man/man8/tipc-socket.8 |  2 --
 tc/tc.c                | 13 +++++++------
 6 files changed, 70 insertions(+), 27 deletions(-)

-- 
2.53.0

