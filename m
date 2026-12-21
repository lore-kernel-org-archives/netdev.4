Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872370;
	b=nVXOfgHOpuegNPPNwmvXjSScbetmMd0BQqFMxILEEjAvIBuCfIsY5WRs4ApIcZIW/X2/
	 pVQTGivu9G89U6cwT2Oxa8SQMUpvixPRFh10Qtp+49BOHU073Y1bAZwBQzKuMmjPckxMX
	 Raz2Wii2cWJEJodfXhQ9VZwNgkOV9BVX28exXcVn5078fA9dHSTThDEZn3GA2CAiuaQQ+
	 przILX39Sh37xpAQYBDe8UNNJI9+t8byKzfwaQMCz+mytzV2x1fp4iknhJnkBphrG8msr
	 r6MjNQYu39PeXI2hINwihS1OMHSrSTPJjqqf6z6CxZ9ZOVaaNo0xra6JE1swVtDgk8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:In-Reply-To:References;
	bh=llikqBeLlpcAEEXXsAnhWhBjQ1aiW/lO+BTzEniU+sw=;
	b=jzRmhfdJypFKE40l5X5Em7FLymnNWrboNwCsISebGhAMQE0wCk1MIFguxpfrWpZWiaR3
	 qi7qvLoT4yp/j6sBwaX1vP1mfmM7t2FxUTe3H/tkUVTQxW57bkQdjUxdRZbjA8xzde6td
	 kGRNa8jXM3rrrgSjDuSNQ6nMqXWSEdXfgbRy+AfBPTibVYDZSI4oWPUOi/k3qFmKIRN2M
	 1U82HqmP4zP4PKMnPfoVVq9sCK/Qcz2zeZdGru1JGOdzyzxY1HppWQ12vs7NAbyXvZ9mE
	 sfpaigOnH4omTWPu6SHLUPNwyP2SKU1myuBIwunrSd5MScKyLKI7MZSNwdhPw1kx9Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="DzCv/Df4";
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65451606A330
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 16:59:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65451606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DzCv/Df4
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c8208ceb8dso6063046a12.1
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 08:59:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797872369; x=1798477169; darn=vger.kernel.org;
        h=references:in-reply-to:content-transfer-encoding:content-type
         :mime-version:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=llikqBeLlpcAEEXXsAnhWhBjQ1aiW/lO+BTzEniU+sw=;
        b=DzCv/Df4YVCC0+1ypkTtFPSvX/4EGFb9Iy0R8xOezzX+7Mf2wW1YtK3V7EKNDQMCC/
         pvQHqTa6jeAWqbxZsJtzjkPBqy2b6qvES7e6q4O9YIPXMW4z7gA4ftpL2udGmfvlmTSW
         EWx8Y62kVN73h4tFFcMDHsY5OkfAmDPBmlj0JUrHQepmhiCo/rG/dbEdSou8JtguGnRs
         tvEipiaPVFWVVbdAIcwL09vNxYZ3dJfg7cfbofOkPbNeu484aDbOdlo/K552ab3TjMi5
         VreODnHYvzN8NmQAiB6uHE/x5T3jj6g4lzgdLqVq1vpxPezT0e4TzLyjIVjWqkqV5oQ7
         8T5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797872369; x=1798477169;
        h=references:in-reply-to:content-transfer-encoding:content-type
         :mime-version:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=llikqBeLlpcAEEXXsAnhWhBjQ1aiW/lO+BTzEniU+sw=;
        b=RXG654a6E4oYmCGjMaDqfLHHulqp8FmxXAdesSrCz73d/C9qS4mmHTfNXJk4Qowp6u
         zWULhoRseith+DbJT5EB7zOJjLaVIxht7H01/CNeD+5GkXTYBFbYd3SYTrH5duP/emfj
         udtpGQk7MyOK5IouAsuNRCMH6PLu7nhYEMpYA+nTs02aZ6gzJwmOqc90S/XfyQu4zEqN
         Vr7/eH+WagWRv4UplTmfVj0bSnVZuglhOJunRb/2yaubpGO8OndaweddZvqGCCeMpPX8
         moKK8FCXDuw0eJRz1uwdEcFzeSmxxUeAM6A03A96DX+7mWgbHGzmZnU2qo23fUCZeaKa
         Tasw==
X-Forwarded-Encrypted: i=1; AL+hErGOz41+xPwN0iLYC7GIpxmMzNt1/sS24ujMxipi1tEfX4xf+tyh9Gi5EnQTomiUgd0G+SM5ZVk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGf1mEdEnXdS0q8g1k3/84twOq4vesle0fXaI3AiLNRGWQTnHJg
	psW6Di/7cokRpb3TrO2P1lQv6lxEfWo01PmbrI1rCGMLyMKqJiCURWlnW/jSFQ6xZeA=
X-Gm-Gg: AZFdTZcx9+WZHLH/5lAL+j6J/NPighJCKUu+gn9itZJrfpgTIEC5NpLtYUvDIAsGJ2a
	Wwwcjpf4ls56ErvCyixKt6yoikQz6LDuU4onkI3qinjz2fBmsFMdNaiUX3N4LS7OsV8b8jc7zxi
	wj6sN7Rg0qmU+geXJHF1ga46EWrIowolsSXvgxLojymHlv/FEbDswDyQRFPcLDyeOy13x6DdVZY
	xgxE3ELNjReijJrDw9j3dFiwuXnhzwJQuEIONBiwpiXQfc1d9EemOHwbEuff0kic6BwexYyLdjB
	dPmXDotOeIXPEhEaOR79rTCXpXU6C/can7rvXzhZhraM1+gz0U15DIzbHRHsK8wPeMgO0LOl7mH
	KPfGUTHDqd1F4M/m2QUAFsDdMOgkLCYBe6DIloDW2ES2rh/DNgk459Olbx2hamkcOJup+YDspDm
	A3Zf9v19V+3J0mVZaW+8FY/I0hPk5P0zSPodHam/M2kAMVEYtTgtjFjV4oIR+R0bSnOCVBglf0T
	2zqhT4jjUjiaOzEH1F2fCYXmObjNqwh0ZI4PMzD10uwSRaeFLx+3K7904OuAHQkNlCTNa/5aklb
	Xl1iEi8kZjq+GTJIRBWWV1JMieF2KBORSJW/PpPTqF0=
X-Received: by 2002:a05:6402:1f46:b0:6bc:6c5c:c786 with SMTP id 4fb4d7f45d1cf-6ce6449751fmr3926578a12.37.1797872368578;
        Mon, 21 Dec 2026 08:59:28 -0800 (PST)
Received: from gmail.com ([79.137.174.228])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce43f60b14sm2108017a12.10.2026.12.21.08.59.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 08:59:27 -0800 (PST)
From: Alexander Lopintsev <cldlss@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com, intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, marcin.szycik@linux.intel.com
Subject: Re: [PATCH net v4] iavf: restore queues after failed VF reset
Date: Mon, 21 Dec 2026 19:59:15 +0300
Message-ID: <179787235520.19620.2560762793775113396.iavf-v4-dec14-reply@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
In-Reply-To: <179724193681.3136.12221060246406022047@kernel.org>
References: <179689058943.98344.10263372273141815599.iavf-v4@gmail.com> <179724193681.3136.12221060246406022047@kernel.org>

On Mon, Dec 14, 2026 at 09:52:16 +0000, netdev-bot+sashiko@kernel.org wrote:
> Would splitting them into separate patches make review and backporting
> easier?

Yes. Please hold off on v4. I propose sending v5 as a series of
three patches.

1. Restore the NAPI IRQ binding after a successful IRQ request.
2. Prevent ndo_open from freeing IRQs twice when a request fails.
3. Restart the queues after VF reinitialization when the netdev
   still has IFF_UP set but the driver is in __IAVF_DOWN.

Both IRQ fixes are already in v4. They make it safe to retry a
failed queue start. I'd keep only the MAC changes needed for
recovery in the third patch. That patch also needs the resume
change so finish_config can't start queues before the resume reset.

> Would it make sense to move this into its own patch with a Fixes: tag for
> b0ca7dc0e70e?

Yes. I'd use that tag for the first patch. It also fixes the lost
NAPI IRQ binding after a normal close/open.

> Should iavf_reset_step() follow the same unwind ownership rule?

Yes. If Admin Queue initialization fails on a running VF, reset_err
must free the old traffic IRQs. If we rebuild the interrupt scheme,
we've already freed them. The request helper also cleans up after a
partial failure. The extra free in reset_err predates v4. I'd leave
it out of this series.

If the IRQ request fails during automatic restart,
iavf_start_queues() returns the error to iavf_finish_config().
This path never reaches reset_err.

> Can this make the PF see a DEL for an address it never installed?

Yes. In v4, cancelling an unsent ADD leaves a DEL queued. On i40e
that DEL can stop the PF from processing the rest of the batch.

My local version drops cancelled EXTRA entries we never sent, even
across a reset. If we don't know whether the PF installed an address,
we send its DEL separately.

> Does the ndo_set_mac rollback also undo this restore for UC/MC entries,
> not just the primary?

Yes. In my Dec 11 change [1], the sender queues the other addresses
for retry. But local rollback can still delete new UC/MC entries
that the stack considers synced. My mixed-batch tests covered
entries the PF had already acknowledged.

I'd undo only the primary MAC change and keep the pending UC/MC
entries.

> While an ADD send keeps failing locally, is every later pending
> aq_required command starved, with the watchdog polling only every
> 2 seconds?

DEL and queue setup can wait indefinitely. Stats can wake the
watchdog early, but ADD still takes priority. I'd delay only the
failed ADD so independent AQ commands can run.

For queue starts, I've reconsidered the fixed two-second delay in
v4. Each attempt can allocate rings and synchronize IRQs under RTNL.
I'd use exponential backoff as the networking core does for RX
mode [2] and limit repeated error messages.

I'd try immediately, then wait 2, 4, 8, 16 and 32 seconds between
attempts. RX mode stops after four retries. I'd keep trying every
32 seconds so the VF can recover when resources become available.

> Does this recovery path ever restore the VLAN and cloud filters that
> iavf_disable_vf() removed?

No. I checked what happens after iavf_disable_vf().

- The driver deletes the VLAN and ADQ cloud filter lists.
- It can skip Flow Director rules still marked ACTIVE even if the
  PF has lost them.
- It can skip enabling promiscuous or all-multicast mode because
  it still thinks the PF has those modes enabled.

These gaps exist today. With v4, queues can restart automatically
even though tagged traffic may still be dropped or packets may
reach the wrong queue.

For v5, I propose restarting queues automatically only when the
primary MAC and unicast/multicast filters are all we need to restore.
I'd check before the driver clears the lists and again before
restart. I haven't implemented or tested those checks yet.

These checks would apply only to automatic restarts. Administrators
could still bring the interface down and back up, but that may
not restore lost filters.

Tony, Przemek, if the VF needs VLAN filters for nonzero VIDs,
ADQ cloud filters, Flow Director rules or promiscuous/all-multicast
mode restored, can v5 leave the queues stopped and log the reason?
If not, which of these settings must v5 restore?

[1] https://lore.kernel.org/intel-wired-lan/179699108213.26732.12249007405899648204.iavf-v4-review-reply@gmail.com/
[2] d90b85c23b3d ("net: add retry mechanism to ndo_set_rx_mode_async")
    https://git.kernel.org/netdev/net-next/c/d90b85c23b3d

Drafted with AI assistance (Codex).

Thanks,
Alexander
