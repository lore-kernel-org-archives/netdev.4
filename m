Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797900972;
	b=xBXYf6GYyiEcqdNSNDiwHbE//BqJuFW0XxABp7f5aUefdVwdNpHd3ZVrpP0qZKGcCzHI
	 /thJ/UQxxieNasASucPpRpiKOMAc/wZbXvm9Z8u8Ue9V7Btkp7+hGkNyusmbrOocxq7+J
	 vrMP76w8k6cjSUr00Pmw3NIeNx5X80okuULUj0lfu1lfyqb1Gn7ztum+j0Ed6xekhFr+0
	 zzULZMfFPn8+kMmNj3judR6HPWMJGxFufe8w9tTkHAL7DaNQ32rh8SggBFBwMfwTPNASC
	 znm+G85DX3ajJe6Oj4lA2p529bA2IsmusNzHXcBT9KHGAY8c+1N5trlIRGDas+tttPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900972;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZmfA9lqkMajLG9MEfqQUjCCswaMJ0ChCWmIGrdZurCg=;
	b=ONb4pH4r7vE+wQv5YVrVifDcJ42wS2n1cH8MxA6jJRwPkXfYNmwdiQ2M7o9p5VUx802J
	 W+DS1j8h8nD+TV7eehAKfLCSpMzLvwVTVp7XyxKE8bfmulGq8Yj7EiZukqGr4Tx7wnk7w
	 yjDhpwaScWz5C5WuxTgIxExtPVf+wxfDuWxDpMAYjebEQn74GqYhRHQWTONU5gOdAV2uj
	 WDRwb+6YTwd+hfMJaKtuKwFdxYKRo1cSwut4vI4CKdrhOV6ryimwrIibKtyAid11gwyKV
	 0KCvo8BZe4KgmbckGviI6wFJMn9SIpaBTq4GeiSOrzJXngQgbKV1uuzzO39+erbc5Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OCUiE4x1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25C4A606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 00:56:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OCUiE4x1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E43951F000E4;
	Tue, 22 Dec 2026 00:56:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797900972;
	bh=ZmfA9lqkMajLG9MEfqQUjCCswaMJ0ChCWmIGrdZurCg=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=OCUiE4x1kfgZUKanbkjWCB5GjxcxEgiSptRzKF45hHB7WrCo7o1IRIA2tUUBph+sF
	 OjJmOraAVggKFyFCMh+mVY41AIii3XQ7Gq3wxvsqzEl/ojMKeQ2SLsCc53LUteVpbd
	 psbuXGyd4FEvbr9+qzANwJsZTT1oLYUBm8viztMngrFT/mVqPKJ2HnCf9l5UZIvpdJ
	 YU/qUgTUcym8D5AuXlb8YX9o8E74iaxf54vj36se+XQjlzAfo3YnNFgaxE3558ONbZ
	 HJcMOoM7reqq3C687Yewi+QaVVEKUzuRytc7C6xM+JSZUuHGRPUTuvm8opQ1jxMyiA
	 6UYa0NJPO4AIQ==
Message-ID: <b8681433-2183-4f59-8c96-5d3cbfcc51d4@kernel.org>
Date: Mon, 21 Dec 2026 17:56:11 -0700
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
Subject: Re: [PATCH iproute2-next 00/10] ip xfrm: JSON and color output
Content-Language: en-US
To: Stephen Hemminger <stephen@networkplumber.org>, netdev@vger.kernel.org
References: <20261217181719.309782-1-stephen@networkplumber.org>
From: David Ahern <dsahern@kernel.org>
In-Reply-To: <20261217181719.309782-1-stephen@networkplumber.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 12:15 PM, Stephen Hemminger wrote:
> The ip xfrm commands had no JSON support.


claude's review of the series:

Findings
1. Regression: ip -o xfrm sadinfo no longer ends with a newline.
print_sadinfo() replaced fprintf("\n") with print_nl(), which prints \
in oneline mode. print_spdinfo() handles this correctly.

2. Lost data in JSON: leftover unknown flag bits are printed in text
only. Without -s there is no flag-mask either, so an unrecognised flag
shows up as "flag": []. This affects state flags, extra flags and policy
flags.

3. Not raw values: several JSON fields hold text meant for people, which
the json-output.md guidance says to avoid.
   - Lifetime limits come out as strings like "(INF)".
   - The add/use/lastused times are formatted date strings.
   - The tmpl algorithm masks are strings.

4. Format mismatch: print_0xhex() takes an unsigned long long, but the
callers use %x and %08x. It works on little-endian by accident, but it
is undefined behaviour and the compiler can't flag it.

5. Truncation errors: these now go to stderr, which is right. But auth
has already been written to stdout by then, so stdout is left with a
dangling partial line. The messages also lost the prefix and the
attribute name.

6. Minor:
   - alloca() is used for the key hex string.
   - The -mask JSON keys are built with snprintf instead of being constants.
   - Some lines run past 80 columns.
   - The sec-ctx trailing space changed.
   - xfrm monitor is not converted, so -j there still prints text.
   - There are no tests or man page updates.

