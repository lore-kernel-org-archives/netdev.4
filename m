Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665948;
	b=dkejdQy7c5vnCOni0RRWhjlmsO02t4TW9vQo/oPf5aXJFytmCu3Ktrgqzq50APYNYbxG
	 jJ77NnDiryTpDmfeFv2Ph/V6UL1kOUL9LzjJJMYGtAW3nsv9FbiLcXEbkhDxjOB2iYhRf
	 QHMQ9lT7T++wPUHUc6yq5KSw4kxpb03//Y5zLLbLBn6DjxLV7V1B7VWpee9i8gZZX+jdy
	 aWX+a2NF2AG66pqnXlbbZV3DaDIED/o1hdBkEa8jsOOMNRxgL1YBy8yoURLocluca85x4
	 Uopx5k4M0ep6x9VrGiesprQR+2sckwfMixSasqzu6kKJsQoyOGa2gmo0x2hBnS7BSAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665948;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=SXX+AwNLFIk6DBIiap1CKyDI4oOMe+yuxIxauH3Fgdo=;
	b=TeW0hGRJui4oDWhYX5w/fnuSllMRmGuDxyY0RajaaGeUU4RvRzAN9BqnM4G/OujjFXoF
	 2mCUuY7fOc4CUzS/llrENxIrtdpwY1nKc4djgVIK9O60mKLVnH4Mt1fvLP5S9+xqpTPCS
	 8AeJE2x4OJO9j/SDgigHpMJLW3T3Gg+SHSygd2nRUj0vCIOfl+J1RjJN1Z3zHkea0FFH/
	 nCZYqmbyqsZBzCJQF9+wfkzWaT7tvJlS6gnifD8UwaipO8qMM0Ljkh9GluLTBrBfH6l16
	 C8QFuMysTAQDfyg4u7vIXZ/tINLQ1VBpaUxh5bGb0OJE+uPPXfiSv5hcOgS3mTQ81+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A104ta39;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD991606A330
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 17:52:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A104ta39
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A4F71F00936;
	Mon,  7 Dec 2026 17:52:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796665948;
	bh=SXX+AwNLFIk6DBIiap1CKyDI4oOMe+yuxIxauH3Fgdo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=A104ta396P0gbqqDsz5lsG8zB6WYMaH0EpcA0UuntSo+wvN5gcOIwdhrye4VZWC2t
	 kkO43nJEO789iNg1WpdA+X2AxYnk/uEySxGev9NxBndMZEaxjP1XJgeJf8Z0KuXifo
	 PSCIwmqlsWOUkNoYe8nRJEUjkfgbRy/Ncz2Nje8H17DRotSLlSnYSvCqrFTU2ClXZ+
	 g+Ki1f6tU6zmOBKrUHmTJXWlcRxk4vRzmgKA1aLI/sZH7Bm0AbmpiqyEX6/c4YBnhQ
	 6dLw6luiIrG0tXSVpXtHdcCwzbhMFSC2LZgMzSIf8RHwbwXcIJy51A16N0VnYacfRA
	 ImMzbp68M7mHg==
Date: Mon, 7 Dec 2026 17:52:23 +0000
From: Simon Horman <horms@kernel.org>
To: Ahmad Byagowi <ahmadexp@gmail.com>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch,
	arkadiusz.kubalewski@intel.com, davem@davemloft.net,
	edumazet@kernel.org, jiri@resnulli.us, kuba@kernel.org,
	milena.olech@intel.com, pabeni@redhat.com, richardcochran@gmail.com,
	vadim.fedorenko@linux.dev
Subject: Re: [PATCH net v7 3/7] ptp: ocp: preserve timestamp routes on DPLL
 frequency changes
Message-ID: <20261207175223.GO192805@horms.kernel.org>
References: <20261127-timecard-driver-v7-0-ahmadexp@gmail.com>
 <20261127-timecard-driver-v7-3-ahmadexp@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261127-timecard-driver-v7-3-ahmadexp@gmail.com>

On Fri, Nov 27, 2026 at 11:22:58AM -0800, Ahmad Byagowi wrote:
> DPLL frequency set uses a table index as a hardware selector and can
> replace timestamp or counter destinations selected through sysfs.
> Use the encoded selector on inputs and outputs, including ART. Keep
> auxiliary input routes while replacing the frequency-bearing source.
> Reject a zero-encoded 10 MHz selection when auxiliary routes make it
> unrepresentable, without changing the register or connector state.
> 
> Serialize the read and write against sysfs, PTP pin assignments and
> DPLL direction changes. Keep the existing MMIO spinlock inside the
> register accessors.
> 
> For readback, mask out the enable bit and report the configured nominal
> frequency when combined input routes agree. Report zero when there is
> no unambiguous frequency. This does not measure the input signal.
> 
> Developed with coding-assistant support using v6 review feedback.
> 
> Fixes: 09eeb3aecc6c ("ptp_ocp: implement DPLL ops")
> Link: https://lore.kernel.org/r/179579808134.3135.14342336954222031404@kernel.org
> Signed-off-by: Ahmad Byagowi <ahmadexp@gmail.com>

* This patch makes several distinct changes. And should be split into
  separate patches. E.g.:

  1. Correct serialisation
  2. Update ptp_ocp_dpll_frequency_set() to pass tbl[i].value
     to ptp_ocp_sma_store_val()
  3. Preserve aux input routes in ptp_ocp_dpll_frequency_set()
  4. Update ptp_ocp_dpll_frequency_get() to handle combined input routes

* It appears that this patch introduces a bug which is then fixed
  in patch 5/7. I think that can be avoided by squashing that patch into
  #4 above.

* Please prefer locking without using guard()

  Quoting documentation:

  ### Using device-managed and cleanup.h constructs¶

  Netdev remains skeptical about promises of all “auto-cleanup” APIs,
  including even devm_ helpers, historically. They are not the preferred
  style of implementation, merely an acceptable one.

  Use of guard() is discouraged within any function longer than 20 lines,
  scoped_guard() is considered more readable. Using normal lock/unlock is
  still (weakly) preferred.

  Low level cleanup constructs (such as __free()) can be used when building
  APIs and helpers, especially scoped iterators. However, direct use of
  __free() within networking core and drivers is discouraged. Similar
  guidance applies to declaring variables mid-function.

  Link: https://docs.kernel.org/process/maintainer-netdev.html#using-device-managed-and-cleanup-h-constructs

* There is an AI-generated review of this patch, which appears to raise
  some valid issues. I forwarded it as a separate email.

  - It flags calling mutex_destroy(&bp->sma_lock) in ptp_ocp_detach()
    alongside cpld_lock

  - And that masking SMA_SELECT_MASK causes an enabled input with an empty
    selector to match the zero-encoded "10Mhz" entry on SMA2-SMA4

  Link: https://lore.kernel.org/all/20261207173554.424102-1-horms@kernel.org/

-- 
pw-bot: changes-requested
