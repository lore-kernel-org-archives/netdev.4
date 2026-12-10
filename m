Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.245.196.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893083;
	b=vTy+QpV25edPWHIdtcgGYF6jDVzs9ywMOMNZ4TsU83FCjQOSD4++g44QmJls1M5MgT0i
	 sVJ32bvPXQh0mvCfeZAbS6V1FmCvS9dANmOKav0LlVqKoH5Gcu0k8ieGouQJ6tYrsgXRZ
	 j64udED734SF7wp8yLK0GKx8VuA99Qr29mMdjjjEUgKcYkLMzZu52IL1gMWR5kysZCntg
	 aOmelU373aajYJEUQX2m0x6VnQVwc1uaye3a4jE9z9yepxPbUgfdQP0t90g/Zpm/QuamX
	 5McoWsTSja66pAdjKxn/F36FqkkenmTR1GJd+Eb5yp6+vvazjGs+o1+g1ANtj2iyQZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893083;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CCf5rWGKawZ5aGfneK2mxYyUVzFWFq3Z6XPDu6VQAbA=;
	b=FMdVXUSMrtIzRU5vdvbFCfTpo6lYbP/hS3NcGRjqD6VkhBgGsEuRAauB6HA+Ycub6ycm
	 bUYz3orsst92EWO34hlkNZotgnEJDPubWNumsvnnJfIxXqMCrY/OcilWQ25u4SFbk+yA4
	 TE58KocmbRM45nI4jGWa5VDFQBjVLghKC9888A4kXkitFrRKKJ+Dc16Vm5O8vyS0gQW1w
	 Pou5XTeHsGJZZZhHnIZboQPaxUr0Z4TDvql7hqVXbV7Fboxm1ek/u1S5Ewz3NdQfGINeY
	 EafQDZlFuoSOHubeXKEoYUnA/MSXBf6STC6bRPJ2L1DWZnzVQu2qvQH2R+m2cjjawug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nod.at;
	spf=fail smtp.mailfrom=nod.at;
	dkim=pass header.d=nod.at header.i=@nod.at header.a=ed25519-sha256 header.s=v1-ed25519-20260901 header.b=MFAL8YuB;
	dkim=pass header.d=nod.at header.i=@nod.at header.a=rsa-sha256 header.s=v1-rsa-20260901 header.b=aO+7Y5zl;
	arc=none smtp.remote-ip=188.245.196.96
Received: from calculus.sigma-star.at (calculus.sigma-star.at [188.245.196.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D50C606A31A
	for <netdev@vger.kernel.org>; Thu, 10 Dec 2026 08:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D50C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nod.at
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nod.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=nod.at header.i=@nod.at header.a=ed25519-sha256 header.s=v1-ed25519-20260901 header.b=MFAL8YuB;
	dkim=pass (2048-bit key, unprotected) header.d=nod.at header.i=@nod.at header.a=rsa-sha256 header.s=v1-rsa-20260901 header.b=aO+7Y5zl
DKIM-Signature: v=1; a=ed25519-sha256; s=v1-ed25519-20260901; d=nod.at; c=relaxed/relaxed; r=y;
	h=Date:Message-ID:Subject:To:From; t=1796893049; bh=CCf5rWGKawZ5aGfneK2mxYy
	UVzFWFq3Z6XPDu6VQAbA=; b=MFAL8YuB6sVk9ttgGfV0ERgVlaS+GrsF03d+8ojKUObOOG1i6u
	qsu3gfEZorJrwVad32zcH5yxkFEjcUVb2fDA==;
DKIM-Signature: v=1; a=rsa-sha256; s=v1-rsa-20260901; d=nod.at; c=relaxed/relaxed; r=y;
	h=Date:Message-ID:Subject:To:From; t=1796893049; bh=CCf5rWGKawZ5aGfneK2mxYy
	UVzFWFq3Z6XPDu6VQAbA=; b=aO+7Y5zlEYWzMhVDpfkalp6KN9YqlX+ghkKcq3SfjkocUzAXpm
	hyz0e5C4piJnD3CtIysuKROtJl4c+TdXAHCL9Uiof3u5HaSmhPJOXPwBJskpNEaW3YeDncntIUL
	fnYajpdnAbkRLc9c4sQBYMSJ06cPqFSc9r7KqOMY/8lxa30e9Tu3JIdnWWE0z608MVD8LSCE8bv
	IelOKkOqPyUUNWv5FSNB0PcoybO7AoV2IqBzgTWPRcWYLaZslFULZ+nCAbVyYB8pU/4WiS3pE/5
	ZUTaXU7z2O2adPX3a+kTge4oNV+tHM4sv1RQipmBQ2fsSSuCny2totFjL/Iiey4aoPw==;
From: "Richard Weinberger" <richard@nod.at>
To: "Richard Weinberger (sigma star gmbh)" <rw@kernel.org>,
 <linux-mtd@lists.infradead.org>
Cc: <fuse-devel@lists.linux.dev>, <netdev@vger.kernel.org>,
 <horms@kernel.org>, <pabeni@redhat.com>, <kuba@kernel.org>,
 <edumazet@google.com>, <davem@davemloft.net>, <miklos@szeredi.hu>,
 <vigneshr@ti.com>, <miquel.raynal@bootlin.com>,
 <david.oberhollenzer@sigma-star.at>, <upstream+linux@sigma-star.at>,
 "Amir Goldstein" <amir73il@gmail.com>
Subject: AW: [PATCH 0/10] MUSE: Userspace backed MTD v4
Message-ID: <mxhbq6aq.a580e384-4aeb-4f0e-a6ad-0a37bcbe3673@nod.at>
In-Reply-To: <20261130082634.2750846-1-rw@kernel.org>
References: <20261130082634.2750846-1-rw@kernel.org>
Date: Thu, 10 Dec 2026 08:57:29 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Miklos, Amir,

do you want me to send a v5 with Sashiko's findings folded in
or shall I want for further review comments?

Thanks,
//richard

Am Mon, Nov 30, 2026, 09:26 schrieb Richard Weinberger (sigma star gmbh) <r=
w@kernel.org>:

> From: Richard Weinberger <richard@nod.at>
>=20
> After a long hiatus I finally found some time to work on MUSE again.
>=20
> Rationale:
> ----------
>=20
> A common task when working with flash devices is emulating them, to run
> tests or to inspect dumps from real hardware. The MTD subsystem has plent=
y
> of emulators for that: mtdram, block2mtd, nandsim.
>=20
> Each of them implements an ad-hoc MTD and has various drawbacks.
> Over the last years some developers tried to extend them, but these attem=
pts
> were often rejected because they just added more ad-hoc features instead =
of
> addressing the overall problems.
>=20
> MUSE is a novel approach to address the need for advanced MTD emulators.
> Advanced means in this context: supporting different (vendor specific) im=
age
> formats, different ways of fault injection (fuzzing), and recording and
> replaying IO to emulate power cuts.
>=20
> The core goal of MUSE is to have the complexity on the userspace side and
> only a small MTD driver in kernelspace.
> While playing with different approaches I realized that FUSE offers every=
thing
> we need. So MUSE is a little like CUSE, except that it does not implement=
 a
> bare character device but an MTD.
>=20
> Users of MUSE:
> --------------
>=20
> mtdsim[0] is a MUSE based MTD simulator written in Rust I'm currently wor=
king
> on. So far it can simulate NOR, RAM and NAND style flashes. It can operat=
e in
> memory and read/write nanddump style images. It also supports injecting
> bit-flips, and recording and replaying IO for deterministic power-cut tes=
ting
> of the users on top of the MTD.
>=20
> [0]: https://git.infradead.org/users/rw/mtdsim.git
>=20
> Changelog:
> ----------
>=20
> Changes since v3:
> - Moved MUSE driver to drivers/mtd/
> - Moved transport related FUSE header defines to include/net/fuse.h,
>   including CUSE specific adoptions.
> - Many minor bug fixes
> - Support for in- and out-band within the same MTD operation
> - Code rebased to 7.4-rc4
>=20
> Changes since v2 (RFC):
> - OOB support
> - MUSE_READ/WRITE opcodes are no longer a min IO MTD unit
> - MTD partitions support via mtdparts string
> - More code cleanup
> - Code rebased to 5.11-rc4
>=20
> Changes since v1 (RFC):
> - Rewrote IO path, fuse_direct_io() is no longer used.
>   Instead of cheating fuse_direct_io() use custom ops to implement
>   reading and writing. That way MUSE no longer needs a dummy file object
>   nor a fuse file object.
>   In MTD all IO is synchronous and operations on kernel buffers, this
>   makes IO processing simple for MUSE.
> - Support for bad blocks.
> - No more (ab)use of FUSE ops such as FUSE_FSYNC.
> - Major code cleanup.
>=20
> This series can also be found at:
> git://git.kernel.org/pub/scm/linux/kernel/git/rw/misc.git muse_v4
>=20
> Richard Weinberger (10):
>   fuse: Share cuse_parse_one() as fuse_kv_parse_one()
>   fuse: Add a public header for users outside of fs/fuse/
>   fuse: Add an interface for userspace backed devices
>   fuse: Convert CUSE to the interface for userspace backed devices
>   fuse: Allow three output arguments per request
>   fuse: Add MUSE specific defines to FUSE interface
>   mtd: Add MTD_MUSE flag
>   mtd: Allow passing a custom mtdparts string to the cmdline parser
>   mtd: Implement MUSE - MTD in userspace
>   MAINTAINERS: Add entry for MUSE
>=20
>  Documentation/ABI/testing/sysfs-class-mtd |   8 +
>  MAINTAINERS                               |   8 +
>  drivers/mtd/Kconfig                       |  15 +
>  drivers/mtd/Makefile                      |   1 +
>  drivers/mtd/muse.c                        | 995 ++++++++++++++++++++++
>  drivers/mtd/parsers/cmdlinepart.c         |  99 ++-
>  fs/fuse/Kconfig                           |   4 +
>  fs/fuse/Makefile                          |   1 +
>  fs/fuse/args.h                            |  44 +-
>  fs/fuse/cuse.c                            | 114 +--
>  fs/fuse/dev.h                             |  12 +-
>  fs/fuse/fuse_dev_i.h                      |   3 +-
>  fs/fuse/fuse_i.h                          |   8 +-
>  fs/fuse/helper.c                          | 242 ++++++
>  include/linux/mtd/partitions.h            |   2 +
>  include/net/fuse.h                        |  98 +++
>  include/uapi/linux/fuse.h                 | 249 +++++-
>  include/uapi/mtd/mtd-abi.h                |   1 +
>  18 files changed, 1736 insertions(+), 168 deletions(-)
>  create mode 100644 drivers/mtd/muse.c
>  create mode 100644 fs/fuse/helper.c
>  create mode 100644 include/net/fuse.h
>=20
> --=20
> 2.55.0
>=20
>=20
